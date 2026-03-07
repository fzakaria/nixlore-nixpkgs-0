From: "Dr Serge" <git@random.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wal-g: 3.0.5 -> 3.0.8, refactor into wal-g-pg with mysql variant
Date: Sat, 07 Mar 2026 01:21:03 +0000
Message-ID: <497414.patch.d956da9b7ba9@nixpkgs.nixlore.dev>
In-Reply-To: <497414@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414/commits/d956da9b7ba90e09e7014592b2021e173135e0e9
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wal-g-pg/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wal-g-pg/package.nix b/pkgs/by-name/wa/wal-g-pg/package.nix
index 2e08d38e38fa..e9f3325af58b 100644
--- a/pkgs/by-name/wa/wal-g-pg/package.nix
+++ b/pkgs/by-name/wa/wal-g-pg/package.nix
@@ -83,7 +83,8 @@ let
 
       postInstall = ''
         mv $out/bin/mysql $out/bin/wal-g-mysql
-      '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      ''
+      + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
         installShellCompletion --cmd wal-g-mysql \
           --bash <($out/bin/wal-g-mysql completion bash) \
           --zsh <($out/bin/wal-g-mysql completion zsh)
