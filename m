From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.vqgan-jax: modernize
Date: Mon, 15 Jun 2026 16:51:47 +0000
Message-ID: <532019.patch.b247e16291ae@nixpkgs.nixlore.dev>
In-Reply-To: <532019@nixpkgs.nixlore.dev>
References: <532019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532019/commits/b247e16291ae9e873abb3c44d0e060159936823b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vqgan-jax/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vqgan-jax/default.nix b/pkgs/development/python-modules/vqgan-jax/default.nix
index ba410f6f1ea6..5c76aa7d2c68 100644
--- a/pkgs/development/python-modules/vqgan-jax/default.nix
+++ b/pkgs/development/python-modules/vqgan-jax/default.nix
@@ -12,6 +12,9 @@
 buildPythonPackage {
   pname = "vqgan-jax";
   version = "unstable-2022-04-20";
+  pyproject = true;
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "patil-suraj";
@@ -22,8 +25,6 @@ buildPythonPackage {
 
   build-system = [ setuptools ];
 
-  pyproject = true;
-
   buildInputs = [ jaxlib ];
 
   dependencies = [
