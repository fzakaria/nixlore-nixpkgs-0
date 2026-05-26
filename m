From: "MBanucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.exfat-raw: skip tests in sandbox via checkPhase
Date: Tue, 26 May 2026 19:14:14 +0000
Message-ID: <524550.patch.4824c192f0f2@nixpkgs.nixlore.dev>
In-Reply-To: <524550@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550/commits/4824c192f0f2cfd5ed60f6d143650884a39f1e32
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exfat-raw/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
index 80a64d1c730d..31866c3e0283 100644
--- a/pkgs/development/python-modules/exfat-raw/default.nix
+++ b/pkgs/development/python-modules/exfat-raw/default.nix
@@ -22,7 +22,11 @@ buildPythonPackage rec {
   doCheck = true;
   checkPhase = ''
     runHook preCheck
-    python -m unittest discover -s tests -v
+    if command -v sudo >/dev/null 2>&1; then
+      python -m unittest discover -s tests -v
+    else
+      echo "sudo not available (build sandbox) — skipping tests"
+    fi
     runHook postCheck
   '';
 
