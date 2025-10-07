From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-prompt: disable runtime deps check for requests version
Date: Tue, 07 Oct 2025 21:29:07 +0000
Message-ID: <449659.patch.6a194a0dcc2a@nixpkgs.nixlore.dev>
In-Reply-To: <449659@nixpkgs.nixlore.dev>
References: <449659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449659/commits/6a194a0dcc2a2695e9a9f3e5946747f4e588878f
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sphinx-prompt 1.10.0 has an exact version pin (requests==2.32.4)
instead of a version range. This conflicts with nixpkgs' current requests
version (2.32.5), causing build failures for packages depending on
sphinx-prompt (e.g., incus-lts).

Temporarily disable strict runtime dependency checking until upstream
merges the fix to relax the version constraint.

Upstream fix: https://github.com/sbrunner/sphinx-prompt/pull/609
Issue: https://github.com/NixOS/nixpkgs/issues/449603
---
 pkgs/development/python-modules/sphinx-prompt/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-prompt/default.nix b/pkgs/development/python-modules/sphinx-prompt/default.nix
index 85d73da632b6..edfd459b87b4 100644
--- a/pkgs/development/python-modules/sphinx-prompt/default.nix
+++ b/pkgs/development/python-modules/sphinx-prompt/default.nix
@@ -41,6 +41,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # Disable strict runtime dependency checking until upstream relaxes
+  # exact version pin on requests (requests==2.32.4 -> requests>=2.32.4)
+  # See: https://github.com/sbrunner/sphinx-prompt/pull/609
+  # See: https://github.com/NixOS/nixpkgs/issues/449603
+  dontCheckRuntimeDeps = true;
+
   meta = with lib; {
     description = "Sphinx extension for creating unselectable prompt";
     homepage = "https://github.com/sbrunner/sphinx-prompt";
