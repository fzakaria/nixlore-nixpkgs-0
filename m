From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: use generic installation script on loongarch64
Date: Sun, 20 Jul 2025 05:50:33 +0000
Message-ID: <426834.patch.f1415c4e5564@nixpkgs.nixlore.dev>
In-Reply-To: <426834@nixpkgs.nixlore.dev>
References: <426834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426834/commits/f1415c4e556416c8b720bfcc8a40940fba4fc98f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/build.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 069fb6cd4d66..67241b0df6ad 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -197,6 +197,21 @@ lib.makeOverridable (
       # Required for deterministic builds along with some postPatch magic.
       ++ optional (lib.versionOlder version "5.19") ./randstruct-provide-seed.patch
       ++ optional (lib.versionAtLeast version "5.19") ./randstruct-provide-seed-5.19.patch
+      # Starting with Linux 6.16, LoongArch uses the generic script/install.sh
+      # to perform the make install operation.
+      # We backport the relevant commit to earlier versions so that
+      # we don't have to maintain some postInstall logic for LoongArch.
+      ++
+        optional
+          (
+            lib.versionAtLeast version "5.19"
+            && lib.versionOlder version "6.16"
+            && stdenv.hostPlatform.isLoongArch64
+          )
+          (fetchpatch {
+            url = "https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/patch/?id=75cffd392bfabc30ee88836887ea5439ec3b8089";
+            hash = "sha256-CtalygmqI9yk4JnXdSTqUBjA//7vTgKTHQ/64Ylb1RQ=";
+          })
       # Linux 5.12 marked certain PowerPC-only symbols as GPL, which breaks
       # OpenZFS; this was fixed in Linux 5.19 so we backport the fix
       # https://github.com/openzfs/zfs/pull/13367
