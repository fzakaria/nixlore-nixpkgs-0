From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.edalize: add cocotb dependency edalize complains if it doesn't find cocotb in the sim flow
Date: Wed, 25 Feb 2026 17:20:25 +0000
Message-ID: <494093.patch.ed231b07fcde@nixpkgs.nixlore.dev>
In-Reply-To: <494093@nixpkgs.nixlore.dev>
References: <494093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494093/commits/ed231b07fcde8a5c21ec506aa6a91043d661b146
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edalize/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/edalize/default.nix b/pkgs/development/python-modules/edalize/default.nix
index 0e3babdbb30a..4473c35d79d0 100644
--- a/pkgs/development/python-modules/edalize/default.nix
+++ b/pkgs/development/python-modules/edalize/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   setuptools-scm,
+  cocotb,
   coreutils,
   jinja2,
   pandas,
@@ -38,6 +39,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ jinja2 ];
 
+  dependencies = [ cocotb ];
+
   optional-dependencies = {
     reporting = [
       pandas
