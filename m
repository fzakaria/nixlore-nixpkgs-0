From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domainpc: init at 0.2
Date: Fri, 30 Jan 2026 22:56:58 +0000
Message-ID: <485497.patch.e27fad0a4e1a@nixpkgs.nixlore.dev>
In-Reply-To: <485497@nixpkgs.nixlore.dev>
References: <485497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485497/commits/e27fad0a4e1a7c6ee2c64fd8c1a60fa68b145b72
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/domainpc/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/domainpc/default.nix

diff --git a/pkgs/development/ocaml-modules/domainpc/default.nix b/pkgs/development/ocaml-modules/domainpc/default.nix
new file mode 100644
index 000000000000..336f7c9c0730
--- /dev/null
+++ b/pkgs/development/ocaml-modules/domainpc/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  processor,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "domainpc";
+  version = "0.2";
+
+  minimalOCamlVersion = "5.1";
+
+  src = fetchFromGitHub {
+    owner = "ocamlpro";
+    repo = "domainpc";
+    tag = finalAttrs.version;
+    hash = "sha256-VyCbxVikV0+YZzgC/8i4RLxVWN3TMS6n0qR72SmVwI8=";
+  };
+
+  propagatedBuildInputs = [
+    processor
+  ];
+
+  meta = {
+    description = "Domain Per Core, spawn domains ensuring that they run on separate cores";
+    homepage = "https://github.com/ocamlpro/domainpc";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ redianthus ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index c988bf11ada0..0247134879da 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -456,6 +456,8 @@ let
 
         domain_shims = callPackage ../development/ocaml-modules/domain_shims { };
 
+        domainpc = callPackage ../development/ocaml-modules/domainpc { };
+
         domainslib = callPackage ../development/ocaml-modules/domainslib { };
 
         dose3 = callPackage ../development/ocaml-modules/dose3 { };
