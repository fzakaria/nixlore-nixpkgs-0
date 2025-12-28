From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-continuwuity: 0.5.0-rc.8.1 -> 0.5.0
Date: Sun, 28 Dec 2025 18:06:23 +0000
Message-ID: <474852.patch.ec2da12da8c6@nixpkgs.nixlore.dev>
In-Reply-To: <474852@nixpkgs.nixlore.dev>
References: <474852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474852/commits/ec2da12da8c68d1d395446a58e4bd332a00bedff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d7030cb579163b70a2da200fa37ebf52baa24bde)
---
 .../continuwuity-exploit-fix.diff             | 51 -------------------
 .../ma/matrix-continuwuity/package.nix        | 11 ++--
 2 files changed, 3 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/ma/matrix-continuwuity/continuwuity-exploit-fix.diff

diff --git a/pkgs/by-name/ma/matrix-continuwuity/continuwuity-exploit-fix.diff b/pkgs/by-name/ma/matrix-continuwuity/continuwuity-exploit-fix.diff
deleted file mode 100644
index 5f1f4f0f0c12..000000000000
--- a/pkgs/by-name/ma/matrix-continuwuity/continuwuity-exploit-fix.diff
+++ /dev/null
@@ -1,51 +0,0 @@
-diff --git a/src/api/server/invite.rs b/src/api/server/invite.rs
-index 78a65fe8..d284fedd 100644
---- a/src/api/server/invite.rs
-+++ b/src/api/server/invite.rs
-@@ -61,6 +61,46 @@ pub(crate) async fn create_invite_route(
- 	let mut signed_event = utils::to_canonical_object(&body.event)
- 		.map_err(|_| err!(Request(InvalidParam("Invite event is invalid."))))?;
- 
-+	// Ensure this is a membership event
-+	if signed_event
-+		.get("type")
-+		.expect("event must have a type")
-+		.as_str()
-+		.expect("type must be a string")
-+		!= "m.room.member"
-+	{
-+		return Err!(Request(BadJson(
-+			"Not allowed to send non-membership event to invite endpoint."
-+		)));
-+	}
-+
-+	let content: RoomMemberEventContent = serde_json::from_value(
-+		signed_event
-+			.get("content")
-+			.ok_or_else(|| err!(Request(BadJson("Event missing content property"))))?
-+			.clone()
-+			.into(),
-+	)
-+	.map_err(|e| err!(Request(BadJson(warn!("Event content is empty or invalid: {e}")))))?;
-+
-+	// Ensure this is an invite membership event
-+	if content.membership != MembershipState::Invite {
-+		return Err!(Request(BadJson(
-+			"Not allowed to send a non-invite membership event to invite endpoint."
-+		)));
-+	}
-+
-+	// Ensure the sending user isn't a lying bozo
-+	let sender_server = signed_event
-+		.get("sender")
-+		.try_into()
-+		.map(UserId::server_name)
-+		.map_err(|e| err!(Request(InvalidParam("Invalid sender property: {e}"))))?;
-+	if sender_server != body.origin() {
-+		return Err!(Request(Forbidden("Sender's server does not match the origin server.",)));
-+	}
-+
-+	// Ensure the target user belongs to this server
- 	let recipient_user: OwnedUserId = signed_event
- 		.get("state_key")
- 		.try_into()
diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index 4654fd566af7..b22e8f393da6 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -77,22 +77,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
-  version = "0.5.0-rc.8.1";
+  version = "0.5.0";
 
   src = fetchFromGitea {
     domain = "forgejo.ellis.link";
     owner = "continuwuation";
     repo = "continuwuity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UHlKAYgIkVtZJV+H2Xl7HssV03Q3XNxluMfLRY2e+Do=";
+    hash = "sha256-k+B7OjOoVd/vcy/jKBEXAXOolnWt4RoPhJucMwYxyEk=";
   };
 
-  # https://forgejo.ellis.link/continuwuation/continuwuity/commit/b2bead67ac8bc45de9a612578f295e5b7fc6c2b5
-  # https://forgejo.ellis.link/continuwuation/continuwuity/commit/7fa4fa98628593c1a963f5aa8dbc3657d604b047
-  # this patch is probably unneeded with the next release
-  patches = [ ./continuwuity-exploit-fix.diff ];
-
-  cargoHash = "sha256-imfpl+72zlqeEREdTGFG3bsMdPTXe/sb1uGvMC6BGT0=";
+  cargoHash = "sha256-xqP2wOaGJEcn/ZF8u1Ol6j7zyr/3dLHKU6eYQfIBr7o=";
 
   nativeBuildInputs = [
     pkg-config
