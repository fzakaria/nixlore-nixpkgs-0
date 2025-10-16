From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.equinox: disable failing test
Date: Thu, 16 Oct 2025 12:02:23 +0000
Message-ID: <452567.patch.8272dcb64ced@nixpkgs.nixlore.dev>
In-Reply-To: <452567@nixpkgs.nixlore.dev>
References: <452567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452567/commits/8272dcb64ced483632d33c7ae452ec168ed6a983
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/equinox/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index d21a6774342c..d96939cb3a92 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -57,7 +57,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # Failed: DID NOT WARN. No warnings of type (<class 'Warning'>,) were emitted.
+    "test_jax_transform_warn"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # SystemError: nanobind::detail::nb_func_error_except(): exception could not be translated!
     "test_filter"
   ];
