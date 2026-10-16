From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpark-variant: init at 1.4.0
Date: Fri, 16 Oct 2026 14:58:48 +0000
Message-ID: <574867.patch.2629e4f4c6de@nixpkgs.nixlore.dev>
In-Reply-To: <574867@nixpkgs.nixlore.dev>
References: <574867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574867/commits/2629e4f4c6de61417e3d4e081038c5ff04aa5893
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpark-variant/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpark-variant/package.nix

diff --git a/pkgs/by-name/mp/mpark-variant/package.nix b/pkgs/by-name/mp/mpark-variant/package.nix
new file mode 100644
index 000000000000..67966f984c40
--- /dev/null
+++ b/pkgs/by-name/mp/mpark-variant/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "mpark-variant";
+  version = "v1.4.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "mpark";
+    repo = "variant";
+    tag = "v1.4.0";
+    hash = "sha256-RAIJTLFtvQFFyTapIwCHWT3IlyXMe8cEWdjRfHFp6D8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "C++17 `std::variant` for C++11/14/17";
+    homepage = "https://github.com/mpark/variant";
+    license = licenses.bsl11;
+    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ arntanguy ];
+  };
+}
