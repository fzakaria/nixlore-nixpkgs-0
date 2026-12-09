From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] policyserv-setup-bot: init at 0.0.8
Date: Wed, 09 Dec 2026 16:31:40 +0000
Message-ID: <599908.patch.65f3236b35c5@nixpkgs.nixlore.dev>
In-Reply-To: <599908@nixpkgs.nixlore.dev>
References: <599908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599908/commits/65f3236b35c51bf9d19639d361be36e48f4fb75e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16b4a6b65ac24f3616ccfab9fb89cc2ee3a34db9)
---
 .../po/policyserv-setup-bot/package.nix       | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/po/policyserv-setup-bot/package.nix

diff --git a/pkgs/by-name/po/policyserv-setup-bot/package.nix b/pkgs/by-name/po/policyserv-setup-bot/package.nix
new file mode 100644
index 000000000000..99c9c1f9475f
--- /dev/null
+++ b/pkgs/by-name/po/policyserv-setup-bot/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  matrix-sdk-crypto-nodejs,
+  nodejs,
+  tsx,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "policyserv-setup-bot";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "matrix-org";
+    repo = "policyserv-setup-bot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OmQGFRdek+BahfFf9kM5GAIju+dlJOAF0L/oxeZb3Z4=";
+  };
+
+  npmDepsHash = "sha256-CbcIALIGrDb50Onw7y7+6ne87KzKsvdY0ECEp9ZPDH8=";
+
+  dontNpmBuild = true;
+
+  postInstall = ''
+    cryptoPath="$out/lib/node_modules/policyserv-setup-bot/node_modules/@matrix-org/matrix-sdk-crypto-nodejs"
+    rm -rf "$cryptoPath"
+    ln -s ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
+      "$cryptoPath"
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/policyserv-setup-bot \
+      --add-flags "${lib.getExe tsx}" \
+      --add-flags "$out/lib/node_modules/policyserv-setup-bot/src/index.ts"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Matrix bot to set up communities with policyserv";
+    homepage = "https://github.com/matrix-org/policyserv-setup-bot";
+    changelog = "https://github.com/matrix-org/policyserv-setup-bot/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "policyserv-setup-bot";
+  };
+})
