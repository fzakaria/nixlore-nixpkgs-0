From: "N4CH723HR3R" <n4ch723hr3r_github_com@toaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-continuwuity: fix exploit in create_invite_route function
Date: Mon, 22 Dec 2025 02:19:27 +0000
Message-ID: <473139.patch.044f64f3c416@nixpkgs.nixlore.dev>
In-Reply-To: <473139@nixpkgs.nixlore.dev>
References: <473139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473139/commits/044f64f3c416c3980583bab1b3d7e8f3b4e87a78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1d49c752acb33f97837ac863cc0b301fe053120)
---
 .../continuwuity-exploit-fix.diff             | 51 +++++++++++++++++++
 .../ma/matrix-continuwuity/package.nix        |  5 ++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ma/matrix-continuwuity/continuwuity-exploit-fix.diff

diff --git a/pkgs/by-name/ma/matrix-continuwuity/continuwuity-exploit-fix.diff b/pkgs/by-name/ma/matrix-continuwuity/continuwuity-exploit-fix.diff
new file mode 100644
index 000000000000..5f1f4f0f0c12
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-continuwuity/continuwuity-exploit-fix.diff
@@ -0,0 +1,51 @@
+diff --git a/src/api/server/invite.rs b/src/api/server/invite.rs
+index 78a65fe8..d284fedd 100644
+--- a/src/api/server/invite.rs
++++ b/src/api/server/invite.rs
+@@ -61,6 +61,46 @@ pub(crate) async fn create_invite_route(
+ 	let mut signed_event = utils::to_canonical_object(&body.event)
+ 		.map_err(|_| err!(Request(InvalidParam("Invite event is invalid."))))?;
+ 
++	// Ensure this is a membership event
++	if signed_event
++		.get("type")
++		.expect("event must have a type")
++		.as_str()
++		.expect("type must be a string")
++		!= "m.room.member"
++	{
++		return Err!(Request(BadJson(
++			"Not allowed to send non-membership event to invite endpoint."
++		)));
++	}
++
++	let content: RoomMemberEventContent = serde_json::from_value(
++		signed_event
++			.get("content")
++			.ok_or_else(|| err!(Request(BadJson("Event missing content property"))))?
++			.clone()
++			.into(),
++	)
++	.map_err(|e| err!(Request(BadJson(warn!("Event content is empty or invalid: {e}")))))?;
++
++	// Ensure this is an invite membership event
++	if content.membership != MembershipState::Invite {
++		return Err!(Request(BadJson(
++			"Not allowed to send a non-invite membership event to invite endpoint."
++		)));
++	}
++
++	// Ensure the sending user isn't a lying bozo
++	let sender_server = signed_event
++		.get("sender")
++		.try_into()
++		.map(UserId::server_name)
++		.map_err(|e| err!(Request(InvalidParam("Invalid sender property: {e}"))))?;
++	if sender_server != body.origin() {
++		return Err!(Request(Forbidden("Sender's server does not match the origin server.",)));
++	}
++
++	// Ensure the target user belongs to this server
+ 	let recipient_user: OwnedUserId = signed_event
+ 		.get("state_key")
+ 		.try_into()
diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index 04fd1951580e..4654fd566af7 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -87,6 +87,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-UHlKAYgIkVtZJV+H2Xl7HssV03Q3XNxluMfLRY2e+Do=";
   };
 
+  # https://forgejo.ellis.link/continuwuation/continuwuity/commit/b2bead67ac8bc45de9a612578f295e5b7fc6c2b5
+  # https://forgejo.ellis.link/continuwuation/continuwuity/commit/7fa4fa98628593c1a963f5aa8dbc3657d604b047
+  # this patch is probably unneeded with the next release
+  patches = [ ./continuwuity-exploit-fix.diff ];
+
   cargoHash = "sha256-imfpl+72zlqeEREdTGFG3bsMdPTXe/sb1uGvMC6BGT0=";
 
   nativeBuildInputs = [
