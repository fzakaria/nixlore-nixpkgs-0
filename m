From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable EROFS per-CPU workers and page cache share
Date: Sat, 21 Nov 2026 04:38:33 +0000
Message-ID: <591151.patch.68cfd34d87d4@nixpkgs.nixlore.dev>
In-Reply-To: <591151@nixpkgs.nixlore.dev>
References: <591151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591151/commits/68cfd34d87d4db16cd0f18112171a8126b59dfa1
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index cdd73b3b85ca..57346ad1e3e9 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -769,6 +769,8 @@ let
 
       EROFS_FS_ZIP_DEFLATE = whenAtLeast "6.6" yes;
       EROFS_FS_ZIP_ZSTD = whenAtLeast "6.10" yes;
+      EROFS_FS_PCPU_KTHREAD = whenAtLeast "6.3" yes;
+      EROFS_FS_PAGE_CACHE_SHARE = whenAtLeast "7.0" yes;
 
       # Native Language Support modules, needed by some filesystems
       NLS = yes;
