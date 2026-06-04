From: "Seudonym" <wk170179@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtexprintf: init at 1.31
Date: Thu, 04 Jun 2026 17:25:54 +0000
Message-ID: <528043.patch.ebf6d65239f2@nixpkgs.nixlore.dev>
In-Reply-To: <528043@nixpkgs.nixlore.dev>
References: <528043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528043/commits/ebf6d65239f2421523e21874f3039638f0e8a38b
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtexprintf/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/li/libtexprintf/package.nix

diff --git a/pkgs/by-name/li/libtexprintf/package.nix b/pkgs/by-name/li/libtexprintf/package.nix
new file mode 100644
index 000000000000..163e97e197b5
--- /dev/null
+++ b/pkgs/by-name/li/libtexprintf/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+stdenv.mkDerivation {
+  pname = "libtexprintf";
+  version = "1.31+1897783";
+
+  src = fetchFromGitHub {
+    owner = "bartp5";
+    repo = "libtexprintf";
+    rev = "18977837b20649d56a651eb6bf846f1c914db77a";
+    hash = "sha256-OXDcohfSfik0H1MpoznN267OVTYkW75N+TIF6lRRvZ0=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  preCheck = ''
+    patchShebangs .
+  '';
+
+  doCheck = true;
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  meta = {
+    description = "Library providing printf-style formatted output routines with tex-like syntax support";
+    homepage = "https://github.com/bartp5/libtexprintf";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.seudonym ];
+    platforms = lib.platforms.unix;
+    mainProgram = "utftex";
+  };
+}
