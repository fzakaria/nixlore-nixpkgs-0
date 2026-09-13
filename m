From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/39] sideswap: make extraWrapProgramArgs a list
Date: Sun, 13 Sep 2026 16:10:44 +0000
Message-ID: <562933.patch.dd6f70dd7bdd@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/dd6f70dd7bddf0bbfc3fa6635016c3a7d1d8c655
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sideswap/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
index 188d1b89a4db..b57b8d21f0b0 100644
--- a/pkgs/by-name/si/sideswap/package.nix
+++ b/pkgs/by-name/si/sideswap/package.nix
@@ -35,13 +35,12 @@ flutter347.buildFlutterApplication (finalAttrs: {
   gitHashes = lib.importJSON ./git-hashes.json;
 
   # Provide OpenGL and libsideswap_client.so for the Flutter application.
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        libsideswap-client
-      ]
-    }
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ libsideswap-client ])
+  ];
 
   # Install icons.
   postInstall = ''
