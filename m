From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spamassassin: modernize
Date: Tue, 27 Oct 2026 17:40:50 +0000
Message-ID: <579732.patch.887e5d1f9fbe@nixpkgs.nixlore.dev>
In-Reply-To: <579732@nixpkgs.nixlore.dev>
References: <579732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579732/commits/887e5d1f9fbe79df613b2dfd64a213871d8686e2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the recently added structuredAttrs, we can use checkFlags directly.
---
 pkgs/by-name/sp/spamassassin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spamassassin/package.nix b/pkgs/by-name/sp/spamassassin/package.nix
index fc41a3aeeab0..9ceaf91b18e6 100644
--- a/pkgs/by-name/sp/spamassassin/package.nix
+++ b/pkgs/by-name/sp/spamassassin/package.nix
@@ -96,7 +96,7 @@ perlPackages.buildPerlPackage rec {
     ];
   preCheck = ''
     substituteInPlace t/spamc_x_e.t \
-      --replace "/bin/echo" "${coreutils}/bin/echo"
+      --replace-fail "/bin/echo" "${coreutils}/bin/echo"
     export C_INCLUDE_PATH='${lib.makeSearchPathOutput "include" "include" [ libxcrypt ]}'
     export HARNESS_OPTIONS="j''${NIX_BUILD_CORES}"
 
@@ -108,7 +108,7 @@ perlPackages.buildPerlPackage rec {
     rm t/spamd_ssl.t
 
     # https://bz.apache.org/SpamAssassin/show_bug.cgi?id=8068
-    checkFlagsArray+=(TEST_FILES='$(shell find t -name *.t -not -name spamd_ssl_accept_fail.t)')
+    checkFlags+=(TEST_FILES='$(shell find t -name *.t -not -name spamd_ssl_accept_fail.t)')
   '';
 
   postInstall = ''
