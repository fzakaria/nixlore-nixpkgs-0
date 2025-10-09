From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidguesser: init at 1.0.5
Date: Thu, 09 Oct 2025 19:08:58 +0000
Message-ID: <450402.patch.17ce8b4c1219@nixpkgs.nixlore.dev>
In-Reply-To: <450402@nixpkgs.nixlore.dev>
References: <450402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450402/commits/17ce8b4c121983c6e21d045cabc1ed5621aa2d7e
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in contribution to #81418
---
 pkgs/by-name/si/sidguesser/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/si/sidguesser/package.nix

diff --git a/pkgs/by-name/si/sidguesser/package.nix b/pkgs/by-name/si/sidguesser/package.nix
new file mode 100644
index 000000000000..f3ba1109de4e
--- /dev/null
+++ b/pkgs/by-name/si/sidguesser/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sidguesser";
+  version = "1.0.5";
+
+  src = fetchFromGitLab {
+    group = "kalilinux";
+    owner = "packages";
+    repo = "sidguesser";
+    # the kali patch release contains required build patches
+    rev = "kali/${finalAttrs.version}-1kali2";
+    hash = "sha256-8rLLXtgckU9fzBjW/h0BqpoiK+9ix4fLx251IhxHCnQ=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  # applying kalilinux build patches
+  prePatch = ''
+    for p in debian/patches/*.patch;do
+      patch -p1 < "$p"
+    done
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 sidguess $out/bin/sidguess
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Guesses SIDs/instances against an Oracle database according to a predefined dictionary file";
+    homepage = "https://www.kali.org/tools/sidguesser/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ makefu ];
+    mainProgram = "sidguess";
+  };
+})
