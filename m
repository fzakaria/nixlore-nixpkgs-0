From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] intel-oneapi.base: fix mkl-libs test passing without finding mkl
Date: Tue, 21 Apr 2026 23:31:40 +0000
Message-ID: <512223.patch.dee374ebea96@nixpkgs.nixlore.dev>
In-Reply-To: <512223@nixpkgs.nixlore.dev>
References: <512223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512223/commits/dee374ebea962c01667166380feae7d3c0f8fcab
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/intel-oneapi/tests.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/intel-oneapi/tests.nix b/pkgs/development/libraries/intel-oneapi/tests.nix
index 53796dcd1abc..d206a48c87f5 100644
--- a/pkgs/development/libraries/intel-oneapi/tests.nix
+++ b/pkgs/development/libraries/intel-oneapi/tests.nix
@@ -24,6 +24,7 @@
     buildPhase = ''
       # This will fail if no libs with mkl- in their name are found
       libs="$(pkg-config --list-all | cut -d\  -f1 | grep mkl-)"
+      [ -n "$libs" ] || { echo "No MKL libs found via pkg-config" >&2; exit 1; }
       for lib in $libs; do
         echo "Testing that the build succeeds with $lib" >&2
         gcc $src -o test-with-$lib $(pkg-config --cflags --libs $lib)
