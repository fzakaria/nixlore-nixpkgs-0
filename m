From: "Baptiste Girardeau" <contact@bgirardeau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macmon: 0.8.2 -> 0.10.0
Date: Sun, 01 Nov 2026 12:33:28 +0000
Message-ID: <581732.patch.c58452db10bd@nixpkgs.nixlore.dev>
In-Reply-To: <581732@nixpkgs.nixlore.dev>
References: <581732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581732/commits/c58452db10bd85201543128c3ba8aef2567fcdfa
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vladkens/macmon/releases/tag/v0.10.0
---
 pkgs/by-name/ma/macmon/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/macmon/package.nix b/pkgs/by-name/ma/macmon/package.nix
index a33c974be45b..8e1d31a97944 100644
--- a/pkgs/by-name/ma/macmon/package.nix
+++ b/pkgs/by-name/ma/macmon/package.nix
@@ -8,16 +8,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "macmon";
-  version = "0.8.2";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "vladkens";
     repo = "macmon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tdWuxpV+AAN189etks6LVo4OYDYQNd9dzfopECFgoR8=";
+    hash = "sha256-/nZTmnM2OT/iDB+vmVd5SptCOCUUF4yn2/Yu45At/0E=";
   };
 
-  cargoHash = "sha256-U71Qrplz2CY5CiYpDjFrtWQOy1J4HE3tMhnRbLXUD7k=";
+  cargoHash = "sha256-hk3PCNLfUrOT+wT8ZLWd2KZWTYK7Kv8+2a1jBIO7Ti8=";
+
+  checkFlags = [
+    # Reads launchd through /bin/ps, which is unavailable in the sandbox
+    "--skip=procs::tests::samples_current_process"
+  ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
