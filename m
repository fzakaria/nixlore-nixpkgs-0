From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: fixes libjpeg-turbo not being used from system
Date: Thu, 02 Oct 2025 16:11:10 +0000
Message-ID: <448025.patch.f0863a5899af@nixpkgs.nixlore.dev>
In-Reply-To: <448025@nixpkgs.nixlore.dev>
References: <448025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448025/commits/f0863a5899af2f9996181e59609cfd0cb864d1c2
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index f1cd98a46ce7..3a81810261fd 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -427,7 +427,16 @@ let
           # happen in 4.4, but an existing fix couldn't be identified.
           ./CSharpLanguage-fix-crash-in-reload_assemblies-after-.patch
         ]
-        ++ lib.optional (lib.versionAtLeast version "4.5") ./fix-freetype-link-error.patch;
+        ++ lib.optionals (lib.versionAtLeast version "4.5") [
+          ./fix-freetype-link-error.patch
+          (fetchpatch {
+            # Remove after Godot 4.5 release
+            # https://github.com/godotengine/godot/pull/110540
+            name = "libjpeg-turbo-not-being-used-from-system-fix.patch";
+            url = "https://github.com/godotengine/godot/commit/6d8aa8582f5c312cd5aab396f90904df1ddc0567.patch";
+            hash = "sha256-dGqSrWoqJ5a8l9V5DYgoXLjECP2HFejioZS6N88Xr7g=";
+          })
+        ];
 
         postPatch = ''
           # this stops scons from hiding e.g. NIX_CFLAGS_COMPILE
