From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.cc-wrapper: bound sanitizer test execution
Date: Sat, 24 Oct 2026 13:28:37 +0000
Message-ID: <578326.patch.d9063b566463@nixpkgs.nixlore.dev>
In-Reply-To: <578326@nixpkgs.nixlore.dev>
References: <578326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578326/commits/d9063b56646387e3ac6a7a38162ac6d644cb17fb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ASan can deadlock before main on recent macOS versions.
---
 pkgs/test/cc-wrapper/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
index 9dc3413f0e04..9714b74d1550 100644
--- a/pkgs/test/cc-wrapper/default.nix
+++ b/pkgs/test/cc-wrapper/default.nix
@@ -154,7 +154,9 @@ stdenv.mkDerivation {
     ${lib.optionalString sanitizersWorking ''
       echo "checking whether sanitizers are fully functional... ">&2
       ${CC} -o sanitizers -fsanitize=address,undefined ${./sanitizers.c}
-      ASAN_OPTIONS=use_sigaltstack=0 ${emulator} ./sanitizers
+      # Sanitizer initialization can deadlock, so bound execution.
+      ASAN_OPTIONS=use_sigaltstack=0 \
+        ${lib.getExe' buildPackages.coreutils "timeout"} --verbose --kill-after=5s 30s ${emulator} ./sanitizers
     ''}
 
     echo "Check whether CC and LD with NIX_X_USE_RESPONSE_FILE hardcodes all required binaries..." >&2
