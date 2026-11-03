From: "mocchii2" <mocchii@muhoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] separan: init at 1.1.2
Date: Tue, 03 Nov 2026 04:03:21 +0000
Message-ID: <582537.patch.818c153701d1@nixpkgs.nixlore.dev>
In-Reply-To: <582537@nixpkgs.nixlore.dev>
References: <582537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582537/commits/818c153701d1a3173e5b1a0d6c254a5bf9ca8f58
X-GitHub-Login: mocchii2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/se/separan/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/se/separan/package.nix

diff --git a/pkgs/by-name/se/separan/package.nix b/pkgs/by-name/se/separan/package.nix
new file mode 100644
index 000000000000..17de25097f97
--- /dev/null
+++ b/pkgs/by-name/se/separan/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "separan";
+  version = "1.1.2";
+
+  src = fetchurl {
+    url = "https://github.com/mocchii2/Separan/releases/download/v${finalAttrs.version}/separan-linux-source.tar.gz";
+    hash = "sha256-MN/4bmNEteUGz9Fsv0Ng9jiMjii+SkQR9Aug1Fgu/ds=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  buildFlags = [ "separan" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 separan $out/bin/separan
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    version_output=$($out/bin/separan --version)
+    test "$version_output" = "${finalAttrs.version}"
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Structural programming language - native C core runtime";
+    homepage = "https://github.com/mocchii2/Separan";
+    changelog = "https://github.com/mocchii2/Separan/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mocchii2 ];
+    mainProgram = "separan";
+    platforms = lib.platforms.unix;
+  };
+})
