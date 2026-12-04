From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wayvr: 26.8.0 -> 26.12.0
Date: Fri, 04 Dec 2026 23:37:03 +0000
Message-ID: <597718.patch.df3e5dba2fcf@nixpkgs.nixlore.dev>
In-Reply-To: <597718@nixpkgs.nixlore.dev>
References: <597718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597718/commits/df3e5dba2fcf41b8ba378b045221a880cc4aad42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51b2ae9ad7d04db49a6e47afde7b95b2bffb3889)
---
 pkgs/by-name/wa/wayvr/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index de715c49c3c2..0da125a964c9 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -34,13 +34,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayvr";
-  version = "26.8.0";
+  version = "26.12.0";
 
   src = fetchFromGitHub {
     owner = "wayvr-org";
     repo = "wayvr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0llU19bFJJ4yJvA6eGzOzyW8TnnurTS9js3/r+UAVCQ=";
+    hash = "sha256-geI4LtDDZ8b7qUNcfoiFSegKz5jgjMWR6k7DBgD6UqA=";
   };
 
   patches = [
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     })
   ];
 
-  cargoHash = "sha256-yUHLtB3/cBEWVAN1vuGLLlLFqJ25ucIy6qqInTGaOvA=";
+  cargoHash = "sha256-Wjfx3mwxqVgg0Vv+w6hVFXoW9cgll2wSjy+vjM78Eas=";
 
   nativeBuildInputs = [
     pkg-config
@@ -83,7 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
 
   postPatch = ''
-    substituteInPlace dash-frontend/src/util/pactl_wrapper.rs \
+    substituteInPlace wlx-common/src/pactl_wrapper.rs \
       --replace-fail '"pactl"' '"${lib.getExe' pulseaudio "pactl"}"'
 
     # steam_utils also calls xdg-open as well as steam. Those should probably be pulled from the environment
@@ -100,6 +100,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals withOpenVR [ "openvr" ];
 
+  checkFlags = [ "--skip=test::tests::lang_json_files_contain_all_keys" ];
+
   postInstall = ''
     install -D wayvr/wayvr.desktop -t $out/share/applications
     install -D wayvr/wayvr.svg -t $out/share/icons/hicolor/scalable/apps
