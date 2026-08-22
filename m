From: "void01n" <aetherlowk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] simplepkg: init at 0.1.0
Date: Sat, 22 Aug 2026 00:09:05 +0000
Message-ID: <555243.patch.c62e318e8b74@nixpkgs.nixlore.dev>
In-Reply-To: <555243@nixpkgs.nixlore.dev>
References: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243/commits/c62e318e8b74f1b4c21f74ca59dfd5643d0a1147
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplepkg/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/si/simplepkg/package.nix

diff --git a/pkgs/by-name/si/simplepkg/package.nix b/pkgs/by-name/si/simplepkg/package.nix
new file mode 100644
index 000000000000..194c93360eeb
--- /dev/null
+++ b/pkgs/by-name/si/simplepkg/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix,
+  git,
+  sqlite,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "simplepkg";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "void01n";
+    repo = "simple-pkg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eYQ7szXFhI8azEz86OL3OjkLbdHtZgADRuZ1A+Gu6/E="; # nix build will report the correct value on first attempt
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fish/vendor_functions.d
+    cp pkg.fish $out/share/fish/vendor_functions.d/
+    cp pkg-import.fish $out/share/fish/vendor_functions.d/
+
+    runHook postInstall
+  '';
+
+  propagatedBuildInputs = [
+    nix
+    git
+    sqlite
+  ];
+
+  meta = {
+    description = "Declarative-feeling pkg manager for NixOS packages.nix";
+    homepage = "https://github.com/void01n/simplepkg";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "pkg";
+    maintainers = with lib.maintainers; [ void01n ];
+  };
+})
