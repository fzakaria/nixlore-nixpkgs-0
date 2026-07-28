From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlgg: init at 20260721
Date: Tue, 28 Jul 2026 15:06:13 +0000
Message-ID: <546715.patch.b247fea8f5fc@nixpkgs.nixlore.dev>
In-Reply-To: <546715@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715/commits/b247fea8f5fc1bbba6667560361a8589b5043bc7
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlgg/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqlgg/package.nix

diff --git a/pkgs/by-name/sq/sqlgg/package.nix b/pkgs/by-name/sq/sqlgg/package.nix
new file mode 100644
index 000000000000..9b67856d0e56
--- /dev/null
+++ b/pkgs/by-name/sq/sqlgg/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  ocamlPackages,
+  fetchFromGitHub,
+}:
+
+ocamlPackages.buildDunePackage (finalAttrs: {
+  pname = "sqlgg";
+  version = "20260721";
+
+  src = fetchFromGitHub {
+    owner = "ygrek";
+    repo = "sqlgg";
+    tag = finalAttrs.version;
+    sha256 = "sha256-I0a+wZ8aWWLjxv6fBCKA/ijFOwTkALsOcVenG4Ykzxg=";
+  };
+
+  nativeBuildInputs = with ocamlPackages; [
+    menhir
+  ];
+
+  buildInputs = with ocamlPackages; [
+    mybuild
+    extlib
+    integers
+    odoc
+    ounit
+    ppx_deriving
+    yojson
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "SQL query parser and binding code generator for C#, C++, Java, OCaml";
+    homepage = "https://ygrek.org/p/sqlgg/";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.niols ];
+    platforms = lib.platforms.all;
+  };
+})
