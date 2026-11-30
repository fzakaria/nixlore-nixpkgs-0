From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fish: fix guard against generating completions at runtime
Date: Mon, 30 Nov 2026 15:00:37 +0000
Message-ID: <595609.patch.3b656fee131b@nixpkgs.nixlore.dev>
In-Reply-To: <595609@nixpkgs.nixlore.dev>
References: <595609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595609/commits/3b656fee131b375602aeeee6d9dbf51aca2c597a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since fish 4.0.0, generated completions have moved from
$__fish_user_data_dir to $__fish_cache_dir
(see PRfish-shell/fish-shell#10464),
making this guard ineffective since then.

(cherry picked from commit 6368ca4d70fe86416c05d2e8b5065b7941f20fa2)
---
 nixos/modules/programs/fish.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index e0814bdeac3b..9516bb4a0542 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -451,8 +451,8 @@ in
       ''
       + ''
         # prevent fish from generating completions on first run
-        if not test -d $__fish_user_data_dir/generated_completions
-          ${pkgs.coreutils}/bin/mkdir $__fish_user_data_dir/generated_completions
+        if not test -d $__fish_cache_dir/generated_completions
+          ${pkgs.coreutils}/bin/mkdir -p $__fish_cache_dir/generated_completions
         end
       '';
 
