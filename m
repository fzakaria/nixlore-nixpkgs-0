From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/93] linux: drop redundant `vmlinux` build target
Date: Sun, 11 Oct 2026 14:00:03 +0000
Message-ID: <572819.patch.31e42e49a678@nixpkgs.nixlore.dev>
In-Reply-To: <572819@nixpkgs.nixlore.dev>
References: <572819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572819/commits/31e42e49a67843460e63190feb132635234ffb9e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel images already depend on `vmlinux` (also, `perf(8)` doesn’t
really need it any more, so the comment is inaccurate).
---
 pkgs/os-specific/linux/kernel/build.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 61de3fb04060..400bafc0adb5 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -220,7 +220,6 @@ lib.makeOverridable (
     buildFlags = [
       "KBUILD_BUILD_VERSION=1-NixOS"
       target
-      "vmlinux" # for "perf" and things like that
       "scripts_gdb"
     ]
     ++ optional isModular "modules"
