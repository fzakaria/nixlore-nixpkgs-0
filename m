From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.git-dummy: cleanup
Date: Thu, 13 Aug 2026 19:59:23 +0000
Message-ID: <552401.patch.7beacf352a5b@nixpkgs.nixlore.dev>
In-Reply-To: <552401@nixpkgs.nixlore.dev>
References: <552401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552401/commits/7beacf352a5be3efca6e08db6c440720ef8d9523
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/git-dummy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/git-dummy/default.nix b/pkgs/development/python-modules/git-dummy/default.nix
index 156ab57fe99b..3090f73161fc 100644
--- a/pkgs/development/python-modules/git-dummy/default.nix
+++ b/pkgs/development/python-modules/git-dummy/default.nix
@@ -20,6 +20,7 @@ buildPythonPackage (finalAttrs: {
   pname = "git-dummy";
   version = "0.1.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "initialcommit-com";
@@ -47,6 +48,9 @@ buildPythonPackage (finalAttrs: {
         --zsh <($out/bin/git-dummy --show-completion zsh)
     '';
 
+  # No python tests nor --version flag
+  doCheck = false;
+
   meta = {
     description = "Generate dummy Git repositories populated with the desired number of commits, branches, and structure";
     homepage = "https://github.com/initialcommit-com/git-dummy";
