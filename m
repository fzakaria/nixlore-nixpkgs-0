From: "Anthony J Mirabella" <a9@aneurysm9.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dtk: init at 0-unstable-2020-05-28
Date: Sun, 15 Feb 2026 08:06:02 +0000
Message-ID: <490598.patch.3603f124fcd0@nixpkgs.nixlore.dev>
In-Reply-To: <490598@nixpkgs.nixlore.dev>
References: <490598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490598/commits/3603f124fcd0934fa30848788241d8e42abe6fc1
X-GitHub-Login: Aneurysm9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony J Mirabella <a9@aneurysm9.com>
---
 pkgs/by-name/dt/dtk/package.nix | 62 +++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/dt/dtk/package.nix

diff --git a/pkgs/by-name/dt/dtk/package.nix b/pkgs/by-name/dt/dtk/package.nix
new file mode 100644
index 000000000000..54e1ca7c0de4
--- /dev/null
+++ b/pkgs/by-name/dt/dtk/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  perl,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "dtk";
+  version = "0-unstable-2020-05-28";
+
+  src = fetchFromGitHub {
+    owner = "synacor";
+    repo = "dtk";
+    rev = "8d0e8707762bf36181db506da383cf4b44fa074a";
+    hash = "sha256-pzYsz2oJRZMA+81h8j+poBkTmkTVVFanwLG3Ll0RcVQ=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    (perl.withPackages (ps: [ ps.TimeDate ]))
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 dtk $out/bin/dtk
+
+    mkdir -p $out/libexec/dtk-modules/parse-formats
+    for f in modules/*; do
+      [ -f "$f" ] && install -m755 "$f" $out/libexec/dtk-modules/
+    done
+    for f in modules/parse-formats/*; do
+      [ -f "$f" ] && install -m755 "$f" $out/libexec/dtk-modules/parse-formats/
+    done
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/dtk \
+      --prefix DTK_MODPATH : $out/libexec/dtk-modules
+    for f in $out/libexec/dtk-modules/*; do
+      [ -f "$f" ] && wrapProgram "$f"
+    done
+    for f in $out/libexec/dtk-modules/parse-formats/*; do
+      [ -f "$f" ] && wrapProgram "$f"
+    done
+  '';
+
+  meta = {
+    description = "Suite of command-line tools for parsing, analyzing, and visualizing logs and datasets";
+    homepage = "https://github.com/synacor/dtk";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    mainProgram = "dtk";
+    maintainers = with lib.maintainers; [ Aneurysm9 ];
+  };
+}
