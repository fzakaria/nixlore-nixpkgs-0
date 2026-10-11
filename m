From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_77/93]_linux:_don=E2=80=99t_run_`make_prepare`_before_ch?= =?utf-8?q?ecking_`modDirVersion`?=
Date: Sun, 11 Oct 2026 14:00:28 +0000
Message-ID: <572819.patch.cf4da14a338e@nixpkgs.nixlore.dev>
In-Reply-To: <572819@nixpkgs.nixlore.dev>
References: <572819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572819/commits/cf4da14a338e16c9509e4ca2d7d451506478c42a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel has an explicit top‐level target for this file we can use
to catch the error more quickly.
---
 pkgs/os-specific/linux/kernel/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 76c502277b04..f9db4974c5d4 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -411,7 +411,7 @@ lib.makeOverridable (
       make "''${makeFlags[@]}" oldconfig
       runHook postConfigure
 
-      make "''${makeFlags[@]}" prepare
+      make "''${makeFlags[@]}" include/config/kernel.release
       actualModDirVersion="$(cat $buildRoot/include/config/kernel.release)"
       if [ "$actualModDirVersion" != "${modDirVersion}" ]; then
         echo "Error: modDirVersion ${modDirVersion} specified in the Nix expression is wrong, it should be: $actualModDirVersion"
