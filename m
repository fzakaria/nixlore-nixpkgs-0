From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix.tests.srcVersion: Tolerate patch versions
Date: Mon, 22 Dec 2025 10:06:41 +0000
Message-ID: <473234.patch.d267b1e3b316@nixpkgs.nixlore.dev>
In-Reply-To: <473234@nixpkgs.nixlore.dev>
References: <473234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473234/commits/d267b1e3b3167d35fd50ff0979dab4a7639a8dc1
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/tests.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/tests.nix b/pkgs/tools/package-management/nix/tests.nix
index 5a7e9c245c86..34c9c7fca22b 100644
--- a/pkgs/tools/package-management/nix/tests.nix
+++ b/pkgs/tools/package-management/nix/tests.nix
@@ -36,9 +36,12 @@
               fi
             ''
           else
-            # exact match
+            # Match base version, ignoring +suffix (which comes from patches)
             ''
-              if [ "$version" != "$srcVersion" ]; then
+              stripSuffix() {
+                echo "$1" | sed 's/+.*//'
+              }
+              if [ "$(stripSuffix "$version")" != "$(stripSuffix "$srcVersion")" ]; then
                 echo "Version mismatch!"
                 exit 1
               fi
