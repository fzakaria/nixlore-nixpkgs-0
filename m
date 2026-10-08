From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libfort: init at 0.5.2
Date: Thu, 08 Oct 2026 15:49:47 +0000
Message-ID: <571773.patch.3adaaad0fdb1@nixpkgs.nixlore.dev>
In-Reply-To: <571773@nixpkgs.nixlore.dev>
References: <571773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571773/commits/3adaaad0fdb172a4a4f4e065a70942a92f053bbf
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfort/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/libfort/package.nix

diff --git a/pkgs/by-name/li/libfort/package.nix b/pkgs/by-name/li/libfort/package.nix
new file mode 100644
index 000000000000..2d9a6547a2a0
--- /dev/null
+++ b/pkgs/by-name/li/libfort/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  glibcLocales,
+}:
+
+stdenv.mkDerivation {
+  pname = "libfort";
+  version = "0.5.2";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "seleznevae";
+    repo = "libfort";
+    tag = "v0.5.2";
+    hash = "sha256-BtezW2cWiSrm8luZHd+fFZpXpjGp5KXxgqFpljMys9A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    glibcLocales
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    export LC_ALL=en_US.UTF-8
+    ctest --output-on-failure
+  '';
+
+  meta = with lib; {
+    description = "C/C++ library to create formatted ASCII tables for console applications";
+    homepage = "https://github.com/seleznevae/libfort";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ arntanguy ];
+  };
+}
