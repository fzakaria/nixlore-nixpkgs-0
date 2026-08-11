From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qemu: remove obsolete substitution
Date: Tue, 11 Aug 2026 13:32:17 +0000
Message-ID: <551496.patch.dbdfa5ea418b@nixpkgs.nixlore.dev>
In-Reply-To: <551496@nixpkgs.nixlore.dev>
References: <551496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551496/commits/dbdfa5ea418b2ef58446fa2207c9563667b4b9cf
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qe/qemu/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 664835691af9..72c09004e547 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -405,15 +405,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace 'timeout: slow_tests' 'timeout: 50 * slow_tests'
     substituteInPlace tests/qtest/meson.build \
       --replace 'timeout: slow_qtests' 'timeout: 50 * slow_qtests'
-    substituteInPlace tests/fp/meson.build \
-      --replace 'timeout: 90)' 'timeout: 300)'
-
-    # point tests towards correct binaries
-    substituteInPlace tests/unit/test-qga.c \
-      --replace '/bin/bash' "$(type -P bash)" \
-      --replace '/bin/echo' "$(type -P echo)"
-    substituteInPlace tests/unit/test-io-channel-command.c \
-      --replace '/bin/socat' "$(type -P socat)"
 
     # combined with a long package name, some temp socket paths
     # can end up exceeding max socket name len
