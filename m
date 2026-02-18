From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: set pname and version
Date: Wed, 18 Feb 2026 09:41:46 +0000
Message-ID: <491705.patch.bfac8372f5b2@nixpkgs.nixlore.dev>
In-Reply-To: <491705@nixpkgs.nixlore.dev>
References: <491705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491705/commits/bfac8372f5b2c0fb48f14471a6d69874ebc6491a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-synapse/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matrix-synapse/package.nix b/pkgs/by-name/ma/matrix-synapse/package.nix
index 38609ee1ba2d..391a46d8b4f7 100644
--- a/pkgs/by-name/ma/matrix-synapse/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse/package.nix
@@ -23,7 +23,8 @@ let
   searchPath = "${pythonEnv}/${matrix-synapse-unwrapped.python.sitePackages}";
 in
 stdenv.mkDerivation {
-  name = (lib.appendToName "wrapped" matrix-synapse-unwrapped).name;
+  pname = (lib.appendToName "wrapped" matrix-synapse-unwrapped).pname;
+  inherit (matrix-synapse-unwrapped) version;
 
   nativeBuildInputs = [
     makeWrapper
