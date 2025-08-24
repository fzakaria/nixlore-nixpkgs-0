From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/generic: Test that ikconfig == configfile
Date: Sun, 24 Aug 2025 10:59:51 +0000
Message-ID: <436442.patch.5cbc5e91ecae@nixpkgs.nixlore.dev>
In-Reply-To: <436442@nixpkgs.nixlore.dev>
References: <436442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436442/commits/5cbc5e91ecaef8ce34db602d21c58de86cfd3107
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For linuxManualConfig, we run make oldconfig. However, the generic
kernels should not have their config change at this point. If it
changed, there's something wrong.

In fact, make oldconfig avoid rewriting the config file if it does not
change, so we can rely on it being an exact match.

Hopefully this means things like the build breaking Rust support
(see #436245) does not happen again.

This depends on IKCONFIG=y, however it is already in our common config,
and thus should only fail if someone uses the generic kernel, *and*
overrides IKCONFIG=n, *and* tries to run this test.
---
 pkgs/os-specific/linux/kernel/generic.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 8899e7bad9d9..7c5f6467fc95 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -398,9 +398,20 @@ let
                       )
                     )).version
                     emptyFile;
+                ikconfigSameAsConfigfile =
+                  pkgsBuildBuild.runCommandNoCC "${finalAttrs.finalPackage.name}-ikconfig-same"
+                    {
+                      nativeBuildInputs = [ pkgsBuildBuild.linux-scripts ];
+                      kernel = "${finalAttrs.finalPackage}/${stdenv.hostPlatform.linux-kernel.target}";
+                    }
+                    ''
+                      extract-ikconfig "$kernel" > ikconfig
+                      diff -U0 "${configfile}" ikconfig
+                      touch "$out"
+                    '';
               in
               {
-                inherit versionDoesNotDependOnPatchesEtc;
+                inherit versionDoesNotDependOnPatchesEtc ikconfigSameAsConfigfile;
                 testsForKernel = nixosTests.kernel-generic.passthru.testsForKernel overridableKernel;
                 # Disabled by default, because the infinite recursion is hard to understand. The other test's error is better and produces a shorter trace.
                 # inherit versionDoesNotDependOnPatchesEtcNixOS;
