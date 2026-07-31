From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libcap_ng: fix passthru.tests.python
Date: Fri, 31 Jul 2026 06:50:55 +0000
Message-ID: <547656.patch.534556a807ea@nixpkgs.nixlore.dev>
In-Reply-To: <547656@nixpkgs.nixlore.dev>
References: <547656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547656/commits/534556a807ea66566a8e93dd4b839de600d9a776
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reported in https://github.com/NixOS/nixpkgs/pull/546283#issuecomment-5135118615
---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fe892cb7ea8..b4e88c3d9b3c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9216,6 +9216,7 @@ self: super: with self; {
     {
       python,
       pythonImportsCheckHook,
+      libcap_ng, # for python3Packages.libcap_ng.tests.python passthru
     }@python3Packages:
     toPythonModule (
       pkgs.libcap_ng.override {
