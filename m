From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.hardeningFlags: only inspect .text section in instructionPresenceTest
Date: Thu, 19 Feb 2026 19:32:37 +0000
Message-ID: <492221.patch.34a81df019bc@nixpkgs.nixlore.dev>
In-Reply-To: <492221@nixpkgs.nixlore.dev>
References: <492221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492221/commits/34a81df019bc3bf5221337111046eacf661b461b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

other sections may include code that doesn't originate from
the compiler under test or may not obey flags in the same
way.

this should fix our pacret-detecting tests.
---
 pkgs/test/cc-wrapper/hardening.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index fae8d72c2989..fe00383b5af6 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -272,6 +272,7 @@ let
       ''
         touch $out
         if $OBJDUMP -d \
+          -j .text \
           --no-addresses \
           --no-show-raw-insn \
           "$(PATH=$HOST_PATH type -P test-bin)" \
