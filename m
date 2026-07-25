From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_dash-mpd-cli:_0.2.33_=E2=86=92_0.2.34?=
Date: Sat, 25 Jul 2026 00:22:56 +0000
Message-ID: <545445.patch.b78282c8c4c2@nixpkgs.nixlore.dev>
In-Reply-To: <545445@nixpkgs.nixlore.dev>
References: <545445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545445/commits/b78282c8c4c2166deb42a26324b9d732f4811498
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/emarsden/dash-mpd-cli/releases/tag/v0.2.34
Diff: https://github.com/emarsden/dash-mpd-cli/compare/v0.2.33...v0.2.34
---
 pkgs/by-name/da/dash-mpd-cli/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
index 8b601a3e9820..d52a6d9b4ea6 100644
--- a/pkgs/by-name/da/dash-mpd-cli/package.nix
+++ b/pkgs/by-name/da/dash-mpd-cli/package.nix
@@ -25,19 +25,23 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dash-mpd-cli";
-  version = "0.2.33";
+  version = "0.2.34";
 
   src = fetchFromGitHub {
     owner = "emarsden";
     repo = "dash-mpd-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IPWbS3kIn3rC1s7nJe3Q94scuW87LaQn5KAhXTYvWGg=";
+    hash = "sha256-6iRjceC52HsM9MzmCqiuq5/wP/GC+IR0g/IxoD91uEg=";
   };
 
-  cargoHash = "sha256-MmZwiH1Qzb5MiwhEYsCVo4xD5YmJ+mObpkgc6J0sfuw=";
+  cargoHash = "sha256-9HDpgff+JJY2qIo6Pl96c1wrTP0/j7ikgiG0lU4Nt88=";
 
   __structuredAttrs = true;
 
+  # Needed for HTTP3 support (which is enabled by default):
+  # https://github.com/emarsden/dash-mpd-cli/blob/2d53fa0c077ede18c9cee198903a7884e880d47a/.github/workflows/ci.yml#L5-L7
+  env.RUSTFLAGS = "--cfg reqwest_unstable";
+
   nativeBuildInputs = [
     makeWrapper
     protobuf
