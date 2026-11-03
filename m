From: "mocchii2" <mocchii@muhoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] separan-gw: init at 1.1.2
Date: Tue, 03 Nov 2026 04:03:22 +0000
Message-ID: <582537.patch.73d6f24bcf07@nixpkgs.nixlore.dev>
In-Reply-To: <582537@nixpkgs.nixlore.dev>
References: <582537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582537/commits/73d6f24bcf07aa58854e7343a89ac47eed1f9657
X-GitHub-Login: mocchii2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/se/separan-gw/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/se/separan-gw/package.nix

diff --git a/pkgs/by-name/se/separan-gw/package.nix b/pkgs/by-name/se/separan-gw/package.nix
new file mode 100644
index 000000000000..baf6b7f06b80
--- /dev/null
+++ b/pkgs/by-name/se/separan-gw/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "separan-gw";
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
+  buildFlags = [ "separan-gw" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 separan-gw $out/bin/separan-gw
+    install -Dm644 docs/separan-gw.md docs/separan-gw.ja.md -t $out/share/doc/separan-gw
+    install -Dm644 docs/separan-gw.conf.example -t $out/share/doc/separan-gw
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    version_output=$($out/bin/separan-gw --version)
+    test "$version_output" = "${finalAttrs.version}"
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "FastCGI / stdio / socket gateway worker for the Separan language runtime";
+    homepage = "https://github.com/mocchii2/Separan";
+    changelog = "https://github.com/mocchii2/Separan/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mocchii2 ];
+    mainProgram = "separan-gw";
+    platforms = lib.platforms.unix;
+  };
+})
