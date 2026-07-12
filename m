From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redisvl: fix build with redis 8.0.1
Date: Sun, 12 Jul 2026 15:31:17 +0000
Message-ID: <541076.patch.9d36820963be@nixpkgs.nixlore.dev>
In-Reply-To: <541076@nixpkgs.nixlore.dev>
References: <541076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541076/commits/9d36820963be1523b3a40c39c045265918cdc943
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redisvl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
index 4ceb16d1c2d1..9bb03f6e5aa1 100644
--- a/pkgs/development/python-modules/redisvl/default.nix
+++ b/pkgs/development/python-modules/redisvl/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [ "redis" ];
+
   dependencies = [
     numpy
     pyyaml
