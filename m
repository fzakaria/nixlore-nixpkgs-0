From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] widevine-cdm: fix meta.platforms
Date: Wed, 05 Nov 2025 04:32:51 +0000
Message-ID: <458717.patch.a97d9f3c08a7@nixpkgs.nixlore.dev>
In-Reply-To: <458717@nixpkgs.nixlore.dev>
References: <458717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458717/commits/a97d9f3c08a77324c87825bad427b8c8c55b3def
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/widevine-cdm/meta.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wi/widevine-cdm/meta.nix b/pkgs/by-name/wi/widevine-cdm/meta.nix
index 0a2ea6f1935a..cd4d52954eec 100644
--- a/pkgs/by-name/wi/widevine-cdm/meta.nix
+++ b/pkgs/by-name/wi/widevine-cdm/meta.nix
@@ -7,9 +7,8 @@ lib: {
     jlamur
     bearfm
   ];
-  platforms = lib.map (lib.removeSuffix ".nix") (
-    lib.filter (name: name != "meta.nix" && name != "package.nix") (
-      builtins.attrNames (builtins.readDir ./.)
-    )
-  );
+  platforms = [
+    "x86_64-linux"
+    "aarch64-linux"
+  ];
 }
