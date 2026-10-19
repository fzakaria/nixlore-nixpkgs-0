From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fluidsynth: enable tests
Date: Mon, 19 Oct 2026 22:46:04 +0000
Message-ID: <576152.patch.18c0ee30f044@nixpkgs.nixlore.dev>
In-Reply-To: <576152@nixpkgs.nixlore.dev>
References: <576152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576152/commits/18c0ee30f044225665a751601cffed786071a3b4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluidsynth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index c1006c8d4eeb..1fa233e6557d 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -56,9 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "enable-framework" false);
 
+  doCheck = true;
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  checkTarget = "check";
+
   passthru = {
     signalsmith = {
       dsp = fetchFromGitHub {
