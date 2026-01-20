From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.klayout: fix darwin build
Date: Tue, 20 Jan 2026 21:45:59 +0000
Message-ID: <482085.patch.fb2418260e4a@nixpkgs.nixlore.dev>
In-Reply-To: <482085@nixpkgs.nixlore.dev>
References: <482085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482085/commits/fb2418260e4a4183623faa05a54594a8abe5d6a0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/klayout/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/klayout/default.nix b/pkgs/development/python-modules/klayout/default.nix
index 08a06b34e9b5..21028747e798 100644
--- a/pkgs/development/python-modules/klayout/default.nix
+++ b/pkgs/development/python-modules/klayout/default.nix
@@ -38,6 +38,10 @@ buildPythonPackage rec {
     fixDarwinDylibNames
   ];
 
+  # Ensure that there is enough space for the `fixDarwinDylibNames` hook to
+  # update the install names of the output dylibs.
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
+
   pythonImportsCheck = [ "klayout" ];
 
   meta = {
