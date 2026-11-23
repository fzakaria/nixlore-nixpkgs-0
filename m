From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn: add changelog to metadata
Date: Mon, 23 Nov 2026 15:01:07 +0000
Message-ID: <592152.patch.012748f7d54e@nixpkgs.nixlore.dev>
In-Reply-To: <592152@nixpkgs.nixlore.dev>
References: <592152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592152/commits/012748f7d54e152212d8484554a1c899998e7a14
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openvpn/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index f188f79be11f..d084c0d8b3ca 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -78,6 +78,15 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Robust and highly flexible tunneling application";
     downloadPage = "https://openvpn.net/community-downloads/";
     homepage = "https://openvpn.net/";
+    changelog =
+      let
+        # The changelog moves in v2.7.9, released 5 November 2026, although
+        # Nixpkgs is still on 2.6.23.  Future-proof the URL by handling both
+        # locations.  The conditional test can be removed once we've updated to
+        # v2.7.9.
+        ext = if lib.versionAtLeast finalAttrs.version "2.7.9" then "md" else "rst";
+      in
+      "https://github.com/OpenVPN/openvpn/blob/v${finalAttrs.version}/Changes.${ext}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ peterhoeg ];
     platforms = lib.platforms.unix;
