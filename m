From: "MBanucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.exfat-raw: enable checkPhase with unittest
Date: Tue, 26 May 2026 19:14:13 +0000
Message-ID: <524550.patch.528e41b77b73@nixpkgs.nixlore.dev>
In-Reply-To: <524550@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550/commits/528e41b77b73584c51f36bed49c23b9201a1a78d
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exfat-raw/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
index 9758fadf0728..80a64d1c730d 100644
--- a/pkgs/development/python-modules/exfat-raw/default.nix
+++ b/pkgs/development/python-modules/exfat-raw/default.nix
@@ -19,6 +19,13 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools ];
 
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    python -m unittest discover -s tests -v
+    runHook postCheck
+  '';
+
   meta = with lib; {
     description = "Raw block-level read/write of exFAT filesystem timestamps (birth time, modification time)";
     homepage = "https://github.com/MBanucu/exfat-raw";
