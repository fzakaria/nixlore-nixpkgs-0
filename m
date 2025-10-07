From: "zapashcanon" <leo@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] ocamlPackages.synchronizer: init at 0.1
Date: Tue, 07 Oct 2025 17:44:11 +0000
Message-ID: <449581.patch.c0960d214cdf@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/c0960d214cdfd0883e8f5f56951f0481c479b326
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/synchronizer/default.nix    | 32 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/synchronizer/default.nix

diff --git a/pkgs/development/ocaml-modules/synchronizer/default.nix b/pkgs/development/ocaml-modules/synchronizer/default.nix
new file mode 100644
index 000000000000..8d827b2c0bd9
--- /dev/null
+++ b/pkgs/development/ocaml-modules/synchronizer/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+  prelude,
+}:
+
+buildDunePackage rec {
+  pname = "synchronizer";
+  version = "0.1";
+
+  minimalOCamlVersion = "5.1";
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "synchronizer";
+    tag = version;
+    hash = "sha256-VlKqORXTXafT88GXHIYkz+A1VkEL3jP9SMqDdMyEdrw=";
+  };
+
+  propagatedBuildInputs = [
+    prelude
+  ];
+
+  meta = {
+    homepage = "https://github.com/OCamlPro/synchronizer";
+    description = "Synchronizer to make datastructures thread-safe";
+    changelog = "https://raw.githubusercontent.com/OCamlPro/synchronizer/${src.rev}/CHANGES.md";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ redianthus ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 99de1ad2ed3e..7145b4c80832 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1973,6 +1973,8 @@ let
 
         swhid_core = callPackage ../development/ocaml-modules/swhid_core { };
 
+        synchronizer = callPackage ../development/ocaml-modules/synchronizer { };
+
         syslog = callPackage ../development/ocaml-modules/syslog { };
 
         syslog-message = callPackage ../development/ocaml-modules/syslog-message { };
