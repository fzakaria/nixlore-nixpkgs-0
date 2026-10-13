From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] netbsd: switch to the split GCC package set
Date: Tue, 13 Oct 2026 18:40:40 +0000
Message-ID: <573715.patch.d67ee71d40f7@nixpkgs.nixlore.dev>
In-Reply-To: <573715@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715/commits/d67ee71d40f72d126ca97250f1f853bbefd8edab
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make `useGccNG` the default for every NetBSD platform, as Cygwin's already
is, rather than opting in one example system. NetBSD 11.0 is only supported
with the split set, so this comes straight after the version bump: the
monolithic `gcc` is not kept working for it.

NetBSD is low tier and has to use GCC rather than LLVM, so it is a good
place to dogfood the split set.

With the fixes that follow, GCC 16 builds `hello`, `zlib`, `bash`,
`perl`, `python3` and the NetBSD libc for it.

`x86_64-netbsd-llvm` is unaffected, since `useLLVM` takes precedence.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 lib/systems/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 5b37eb20a874..7a81075643c8 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -163,10 +163,9 @@ let
         # Use the split GCC package set (`gccNGPackages`) instead of the
         # monolithic `gcc`.
         #
-        # I (@Ericson2314) plan on making more obscure low-tier
-        # platforms (e.g. NetBSD) use it soon, so we can dogfood GCC NG
-        # and thereby iron out its bugs.
-        useGccNG = final.isCygwin;
+        # NetBSD is here to dogfood it: it is low tier and has to use GCC
+        # rather than LLVM.
+        useGccNG = final.isCygwin || final.isNetBSD;
 
         libc =
           if final.isDarwin then
