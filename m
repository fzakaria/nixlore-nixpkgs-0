From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gemini-cli-bin: use `ripgrep` from nixpkgs
Date: Mon, 12 Jan 2026 11:30:34 +0000
Message-ID: <479314.patch.3ef7239ed393@nixpkgs.nixlore.dev>
In-Reply-To: <479314@nixpkgs.nixlore.dev>
References: <479314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479314/commits/3ef7239ed3932cb16b3554b0897cce46adefa5d2
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sinclair Mosley <sinclairjmosley@outlook.com>
---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index f3e8edabf114..be2df516208d 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -6,6 +6,7 @@
   sysctl,
   writableTmpDirAsHomeHook,
   nix-update-script,
+  ripgrep,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gemini-cli-bin";
@@ -20,7 +21,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  buildInputs = [ nodejs ];
+  buildInputs = [
+    nodejs
+    ripgrep
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -37,6 +41,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --replace-fail "settings.merged.general?.disableAutoUpdate ?? false" "settings.merged.general?.disableAutoUpdate ?? true" \
       --replace-fail "settings.merged.general?.disableAutoUpdate" "(settings.merged.general?.disableAutoUpdate ?? true)"
 
+    # use `ripgrep` from `nixpkgs`, more dependencies but prevent downloading incompatible binary on NixOS
+    # this workaround can be removed once the following upstream issue is resolved:
+    # https://github.com/google-gemini/gemini-cli/issues/11438
+    substituteInPlace $out/bin/gemini \
+      --replace-fail 'const existingPath = await resolveExistingRgPath();' 'const existingPath = "${lib.getExe ripgrep}";'
+
     runHook postInstall
   '';
 
