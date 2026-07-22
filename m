From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] AxeSMTP: init at 1.7.1
Date: Wed, 22 Jul 2026 12:55:44 +0000
Message-ID: <544544.patch.f9fdaeb2a346@nixpkgs.nixlore.dev>
In-Reply-To: <544544@nixpkgs.nixlore.dev>
References: <544544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544544/commits/f9fdaeb2a3466a86f496b8664ab3d6bb43790d99
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/AxeSMTP/package.nix | 66 +++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ax/AxeSMTP/package.nix

diff --git a/pkgs/by-name/ax/AxeSMTP/package.nix b/pkgs/by-name/ax/AxeSMTP/package.nix
new file mode 100644
index 000000000000..962df0e1051a
--- /dev/null
+++ b/pkgs/by-name/ax/AxeSMTP/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  Pavlov,
+  arpa2cm,
+  arpa2common,
+  cmake,
+  doxygen,
+  graphviz,
+  libev,
+  openssl,
+  python3,
+  quickmem,
+  ragel,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "AxeSMTP";
+  version = "1.7.1";
+
+  src = fetchFromGitLab {
+    owner = "arpa2";
+    repo = "AxeSMTP";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rdICjs9bJPyYhgifq055h0vbp4wD1GFRwZRkhiANT+o=";
+  };
+
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    Pavlov
+    arpa2common
+    cmake
+    doxygen
+    graphviz
+    python3
+    ragel
+  ];
+
+  buildInputs = [
+    arpa2cm
+    arpa2common
+    libev
+    openssl
+    quickmem
+  ];
+
+  prePatch = ''
+    sed -i -e 's/#include <stdbool.h>/#include <stdbool.h>\n#include <stdio.h>/' src/command.rl
+    patchShebangs test
+  '';
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Toolkit, including applications, for modifying SMTP traffic while passing through";
+    homepage = "https://gitlab.com/arpa2/AxeSMTP";
+    # NO license yet? license = lib.licenses.bsd2;
+    teams = with lib.teams; [ ngi ];
+  };
+})
