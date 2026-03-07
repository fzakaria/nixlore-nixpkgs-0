From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Sat, 07 Mar 2026 00:25:26 +0000
Message-ID: <479404.rc2898496567@nixpkgs.nixlore.dev>
In-Reply-To: <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2898496567
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          openssl
> +          python3
> +        ]
> +      }
> +  '';
> +

It would be nice to enable the tests for this derivation

This does require to setup `miltertest`, but here is a patch to do it!

```patch
diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
index dea5ee39519d..3d74d6df36d0 100644
--- a/pkgs/by-name/op/openarc/package.nix
+++ b/pkgs/by-name/op/openarc/package.nix
@@ -11,6 +11,8 @@
   openssl,
   pkg-config,
   python3,
+  python3Packages,
+  dkimpy,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "openarc";
@@ -48,6 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
       }
   '';
 
+  doCheck = true;
+
+  nativeCheckInputs = [
+    python3Packages.pytest
+    python3Packages.miltertest
+    dkimpy
+  ];
+
+  preCheck = ''
+    substituteInPlace test/test_config.py \
+      --replace-fail "def test_config_requiresafekeys" "def disabled_test_config_requiresafekeys"
+  '';
+
   meta = {
     homepage = "https://github.com/flowerysong/OpenARC";
     description = "Open source library and filter for adding Authenticated Received Chain (ARC) support (RFC 8617) to email messages";
diff --git a/pkgs/development/python-modules/miltertest/default.nix b/pkgs/development/python-modules/miltertest/default.nix
new file mode 100644
index 000000000000..ab2267256d8f
--- /dev/null
+++ b/pkgs/development/python-modules/miltertest/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "miltertest";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "flowerysong";
+    repo = "miltertest";
+    tag = "v1.0.0";
+    hash = "sha256-8KpuIR+UxRcJbb2pwKDOkSmyXovlyOa4DpeUDn1oK0Y=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "miltertest" ];
+
+  meta = {
+    description = "Pure python implementation of the milter protocol";
+    homepage = "https://github.com/flowerysong/miltertest";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07f3805cb669..76a8e656b1ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9805,6 +9805,8 @@ self: super: with self; {
 
   millheater = callPackage ../development/python-modules/millheater { };
 
+  miltertest = callPackage ../development/python-modules/miltertest { };
+
   mim-solvers = callPackage ../development/python-modules/mim-solvers { inherit (pkgs) mim-solvers; };
 
   minari = callPackage ../development/python-modules/minari { };

```
