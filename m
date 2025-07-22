From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/56] Revert "nixops_unstablePlugins.nixops-aws: drop"
Date: Tue, 22 Jul 2025 00:23:40 +0000
Message-ID: <427276.patch.9080f428c9bf@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/9080f428c9bf2209feb5ec8d8540e91a68338f3f
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2ffdba973ccab1a88ad2381fa5b65c6fa8973bd7.
---
 .../networking/cluster/nixops/default.nix     |  4 +-
 .../cluster/nixops/plugins/nixops-aws.nix     | 59 +++++++++++++++++++
 2 files changed, 62 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/cluster/nixops/plugins/nixops-aws.nix

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 8dc8c1bb8c44..67899ad924d5 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -33,6 +33,7 @@ let
       with ps;
       (
         rec {
+          nixops-aws = callPackage ./plugins/nixops-aws.nix { };
           nixops-digitalocean = callPackage ./plugins/nixops-digitalocean.nix { };
           nixops-encrypted-links = callPackage ./plugins/nixops-encrypted-links.nix { };
           nixops-hercules-ci = callPackage ./plugins/nixops-hercules-ci.nix { };
@@ -43,7 +44,6 @@ let
           nixopsvbox = nixops-vbox;
         }
         // lib.optionalAttrs config.allowAliases rec {
-          nixops-aws = throw "nixops-aws was broken and was removed from nixpkgs";
           nixops-gce = throw "nixops-gce was broken and was removed from nixpkgs";
           nixops-libvirtd = throw "nixops-libvirtd was broken and was removed from nixpkgs";
           nixops-hetzner = throw "nixops-hetzner was broken and was removed from nixpkgs";
@@ -156,6 +156,8 @@ in
 
   # Not recommended; too fragile.
   nixops_unstable_full = minimal.withPlugins (ps: [
+    # currently broken
+    # ps.nixops-aws
     ps.nixops-digitalocean
     ps.nixops-encrypted-links
     ps.nixops-hercules-ci
diff --git a/pkgs/applications/networking/cluster/nixops/plugins/nixops-aws.nix b/pkgs/applications/networking/cluster/nixops/plugins/nixops-aws.nix
new file mode 100644
index 000000000000..895794d3e0f6
--- /dev/null
+++ b/pkgs/applications/networking/cluster/nixops/plugins/nixops-aws.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, unstableGitUpdater
+, poetry-core
+, boto
+, boto3
+, nixops
+, nixos-modules-contrib
+, typing-extensions
+}:
+
+buildPythonPackage {
+  pname = "nixops-aws";
+  version = "1.0.0-unstable-2024-02-29";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NixOS";
+    repo = "nixops-aws";
+    rev = "d173b2f14ec767d782ceab45fb22b32fe3b5a1f7";
+    hash = "sha256-ocTtc7POt1bugb9Bki2ew2Eh5uc933GftNw1twoOJsc=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+    --replace poetry.masonry.api poetry.core.masonry.api \
+    --replace "poetry>=" "poetry-core>="
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  buildInputs = [
+    nixops
+  ];
+
+  propagatedBuildInputs = [
+    boto
+    boto3
+    nixos-modules-contrib
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "nixops_aws" ];
+
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
+  meta = with lib; {
+    description = "AWS plugin for NixOps";
+    homepage = "https://github.com/NixOS/nixops-aws";
+    license = licenses.lgpl3Only;
+    broken = true; # fails with `nose-1.3.7 not supported for interpreter python3.12`
+    maintainers = nixops.meta.maintainers;
+  };
+}
