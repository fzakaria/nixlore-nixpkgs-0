From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.aiohomematic: check for godevccu version
Date: Sun, 29 Nov 2026 22:44:42 +0000
Message-ID: <595263.patch.dde90c2a5c3d@nixpkgs.nixlore.dev>
In-Reply-To: <595263@nixpkgs.nixlore.dev>
References: <595263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595263/commits/dde90c2a5c3d328f299c2872675dda99f36bc7bd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohomematic/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index 504c5d7f83e6..9a1218f850e1 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -31,6 +31,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-XkVb1CW+H0lmq06lUm19CjGZtIXOR3U5+QPbAYtoZlQ=";
   };
 
+  postPatch = ''
+    test "$(cat .godevccu-version)" = "v${godevccu.version}" \
+      || (echo "error: godevccu version does not match .godevccu-version" && exit 1)
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
