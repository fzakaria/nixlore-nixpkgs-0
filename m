From: "Edwin Mackenzie-Owen" <edwin.mowen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sshd: fix sshd.conf check referencing package's extra outputs
Date: Tue, 13 Jan 2026 18:53:26 +0000
Message-ID: <479779.patch.9e3cf59268fb@nixpkgs.nixlore.dev>
In-Reply-To: <479779@nixpkgs.nixlore.dev>
References: <479779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479779/commits/9e3cf59268fba12a67839dc5a28184f7ca072df0
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check derivation only needs the `sshd` binary (which is in the
regular `out` output) and has no need for the validationPackage's other
outputs that contain header files and man pages.

But when the validationPackage is added to the check derivation's
nativeBuildInputs, the latter references all outputs of the former, or
it at least requires the `dev` output to be present at build time.

This means that these outputs always need to present when rebuilding the
system, even when making changes completely unrelated to SSH.

Because the derivations in `system.checks` are only a build time
dependency of the system derivation but are not added to the system's
runtime closure, and a NixOS configuration otherwise only references its
ssh package's `out` output; the other outputs required at build time may
be garbage-collected from the system at any time [^1][^2].

In the best-case scenario, this only results in the download of
unnecessary store paths from a binary cache.

Other scenarios present larger issues:
- when using a custom package, the entire derivation has to be rebuild
  (recompilation) just to get the dev output back
  - even when the custom package or the system derivation containing it
    is stored on a binary cache, it won't have the output unless build
    time dependencies are pushed to it as well [^3].
- when there's no binary cache available (e.g. no internet connection),
  it might be impossible to rebuild the derivation because of other
  missing build time dependencies
  - again, the changes triggering a new NixOS build can be unrelated to
    SSH and might in themselves not requrie fetching any new store paths
    (e.g. updating a simple config file)

[^1]: Unless `keep-outputs = true` is set in nix.conf, but that is a
      non-default setting and affects the garbage-collection of other
      paths as well
[^2]: There's also the case that the validationPackage is a different
      package than the system's SSH package due to cross-compilation,
      in which case this fix wouldn't do much because even the `out`
      output is not part of the system closure.
[^3]: Users would have to know about it, but it's probably not desirable
      in most cases
---
 nixos/modules/services/networking/ssh/sshd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index f34b8ca2a190..81418cb91f34 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -847,7 +847,7 @@ in
       system.checks = [
         (pkgs.runCommand "check-sshd-config"
           {
-            nativeBuildInputs = [ validationPackage ];
+            nativeBuildInputs = [ validationPackage.out ];
           }
           ''
             ${lib.concatMapStringsSep "\n" (
