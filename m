From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib/tests/test-with-nix: run lib/tests/fetchers.nix in the derivation
Date: Mon, 18 Aug 2025 16:43:23 +0000
Message-ID: <434761.patch.d5edba18e838@nixpkgs.nixlore.dev>
In-Reply-To: <434761@nixpkgs.nixlore.dev>
References: <434761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434761/commits/d5edba18e838970b9c0b895fdb4c279253728aad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This suffers from the same issue as misc.nix tests, because they
were evaluated by the host nix, not the one that is being tested.

(cherry picked from commit 609c8799fa2f2d85d4d709f826f740b69cbdaba9)
---
 lib/tests/test-with-nix.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
index 4e13eef4c5b1..4fc65010b878 100644
--- a/lib/tests/test-with-nix.nix
+++ b/lib/tests/test-with-nix.nix
@@ -18,7 +18,6 @@
 pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
   {
     buildInputs = [
-      (import ./fetchers.nix)
       (import ../path/tests {
         inherit pkgs;
       })
@@ -73,6 +72,9 @@ pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
     echo "Running lib/tests/misc.nix"
     [[ $(nix-instantiate --eval --strict lib/tests/misc.nix | tee /dev/stderr) == '[ ]' ]];
 
+    echo "Running lib/tests/fetchers.nix"
+    [[ $(nix-instantiate --eval --strict lib/tests/fetchers.nix | tee /dev/stderr) == '[ ]' ]];
+
     mkdir $out
     echo success > $out/${nix.version}
   ''
