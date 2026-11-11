From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smb1r: explicitly use `stable` tag for update script
Date: Wed, 11 Nov 2026 13:42:10 +0000
Message-ID: <586726.patch.f0aaceb8c856@nixpkgs.nixlore.dev>
In-Reply-To: <586726@nixpkgs.nixlore.dev>
References: <586726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586726/commits/f0aaceb8c856b6a82bfb7b4c67ea43db03df1a2b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smb1r/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smb1r/package.nix b/pkgs/by-name/sm/smb1r/package.nix
index e8c82c2669ee..2323f54dde3c 100644
--- a/pkgs/by-name/sm/smb1r/package.nix
+++ b/pkgs/by-name/sm/smb1r/package.nix
@@ -82,7 +82,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(.*-stable)$"
+    ];
+  };
 
   meta = {
     description = "Remake / Celebration of the original 'Super Mario Bros.' games";
