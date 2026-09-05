From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pond: init at 0-unstable-2025-01-03
Date: Sat, 05 Sep 2026 03:10:34 +0000
Message-ID: <560094.patch.1a4054474321@nixpkgs.nixlore.dev>
In-Reply-To: <560094@nixpkgs.nixlore.dev>
References: <560094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560094/commits/1a40544743214b0e4a251994edbc4730deff0900
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pond/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/po/pond/package.nix

diff --git a/pkgs/by-name/po/pond/package.nix b/pkgs/by-name/po/pond/package.nix
new file mode 100644
index 000000000000..b36b687ee2b4
--- /dev/null
+++ b/pkgs/by-name/po/pond/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+
+  ncurses,
+}:
+stdenv.mkDerivation {
+  pname = "pond";
+  version = "0-unstable-2025-01-03";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "alice-lefebvre";
+    repo = "pond";
+    rev = "6f7620940d896a1717e764da0b4b41c96362ac8d";
+    hash = "sha256-qQxtEJHRMvR9hmpRbEBmKwuFjjb9FeGLY/LlHdHh+rI=";
+  };
+
+  buildInputs = [ ncurses ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "gcc" "$CC" \
+      --replace-fail "-lcurses" "-lncurses"
+  '';
+
+  installPhase = ''
+    runHook preInstall;
+    install -m555 -Dt $out/bin bin/pond
+    runHook postInstall;
+  '';
+
+  meta = {
+    homepage = "https://gitlab.com/alice-lefebvre/pond";
+    description = "Software that simulates a little pond";
+    mainProgram = "pond";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ wyspr ];
+  };
+}
