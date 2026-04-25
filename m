From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] uutils-coreutils: symlink multicall aliases to fix closure size
Date: Sat, 25 Apr 2026 06:34:32 +0000
Message-ID: <513287.patch.a011879c38e1@nixpkgs.nixlore.dev>
In-Reply-To: <513287@nixpkgs.nixlore.dev>
References: <513287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513287/commits/a011879c38e14897e23fbd25d2ebd8b75259a8c0
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream commit fb76aba95b35 changed the default LN from `ln -sf` to
`ln -f`, so each utility alias is now a hardlink to the 14 MiB
multicall binary. NAR serialization does not preserve hardlinks, so
every alias is stored and downloaded as a full copy, taking the
closure from ~61 MiB to ~1.5 GiB.

https://github.com/uutils/coreutils/commit/fb76aba95b35bf12b0175d67e4b10b2f9910c5df
(cherry picked from commit c0b1550760f07c15589f22b7eacdd4a1763434fe)
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/uu/uutils-coreutils/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index f9d47ba0d558..76d41add46bd 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -86,6 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
+    # Upstream uses hardlinks for the multicall aliases by default, but NAR
+    # serialization does not preserve hardlinks, exploding the closure to
+    # ~100 copies of the 14 MiB binary.
+    LN = "ln -sf";
   }
   // lib.optionalAttrs selinuxSupport {
     SELINUX_INCLUDE_DIR = "${lib.getInclude libselinux}/include";
