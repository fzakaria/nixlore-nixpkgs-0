From: "NRGLine4Sec" <26851996+NRGLine4Sec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxhash: install xxh32sum, xxh64sum, xxh128sum and xxh3sum aliases
Date: Mon, 23 Nov 2026 23:43:11 +0000
Message-ID: <592327.patch.d2e1cebde1e0@nixpkgs.nixlore.dev>
In-Reply-To: <592327@nixpkgs.nixlore.dev>
References: <592327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592327/commits/d2e1cebde1e0879c62200bdb1bc0a35f37ef650b
X-GitHub-Login: NRGLine4Sec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is built with upstream's CMake build, which only installs
the xxhsum binary. Upstream's Makefile `install` target also installs
xxh32sum, xxh64sum, xxh128sum and (since 0.8.3) xxh3sum as symlinks to
xxhsum, together with matching man page links. The older Makefile-based
version of this package shipped them too.

Other distributions ship these aliases by default. Debian, for
instance, installs /usr/bin/xxh32sum, /usr/bin/xxh64sum and
/usr/bin/xxh128sum in its xxhash package and links their man pages
(debian/xxhash.install and debian/xxhash.links). Scripts, docs and
habits that call `xxh128sum` like `sha256sum` therefore break when
moving from Debian to Nix, and users have to write wrappers such as
`xxhsum -H2 "$@"` to get the command back.

Such a wrapper is not strictly equivalent either. xxhsum picks its
algorithm from argv[0], and when called through an alias it also
restricts `--check` to that algorithm, so that `xxh32sum -c` rejects a
list of XXH128 sums, like sha*sum tools do (Cyan4973/xxHash#724).
Plain symlinks give the exact upstream behaviour.

Create the same relative symlinks as the Makefile in postInstall,
using the platform's executable suffix so that the aliases also work
for Windows targets, and link the man pages so that `man xxh128sum`
works. compressManPages rewrites these links to the .gz pages.

Add an installCheckPhase that checks that each alias produces the same
output as `xxhsum -H<n>` and that its `--check` mode accepts the sums
it produced.

The change is purely additive: the existing outputs are unchanged and
only eight symlinks are added.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/xx/xxhash/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/by-name/xx/xxhash/package.nix b/pkgs/by-name/xx/xxhash/package.nix
index 90d7c182fcad..5b8030180521 100644
--- a/pkgs/by-name/xx/xxhash/package.nix
+++ b/pkgs/by-name/xx/xxhash/package.nix
@@ -24,6 +24,38 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeDir = "../build/cmake";
 
+  # The CMake build only installs xxhsum, whereas upstream's Makefile also
+  # installs the xxh32sum, xxh64sum, xxh128sum and xxh3sum aliases and their
+  # man pages. xxhsum selects its algorithm from argv[0], so symlinks suffice.
+  postInstall = ''
+    for alias in xxh32sum xxh64sum xxh128sum xxh3sum; do
+      ln -sf xxhsum${stdenv.hostPlatform.extensions.executable} \
+        "$out/bin/$alias${stdenv.hostPlatform.extensions.executable}"
+      ln -sf xxhsum.1 "$out/share/man/man1/$alias.1"
+    done
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    echo xxhash > input
+    for spec in 0:xxh32sum 1:xxh64sum 2:xxh128sum 3:xxh3sum; do
+      algo=''${spec%%:*}
+      alias=''${spec#*:}
+      expected=$("$out/bin/xxhsum" -H"$algo" input)
+      actual=$("$out/bin/$alias" input)
+      if [ "$actual" != "$expected" ]; then
+        echo "$alias: got '$actual', expected '$expected' (xxhsum -H$algo)"
+        exit 1
+      fi
+      "$out/bin/$alias" input > "input.$alias"
+      "$out/bin/$alias" --check "input.$alias"
+    done
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     description = "Extremely fast hash algorithm";
     longDescription = ''
