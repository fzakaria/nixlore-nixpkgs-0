From: "Wassim Vitols" <wassim.vitols@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet-sdk-setup-hook: fix case where ln fails because file exists
Date: Sat, 27 Sep 2025 04:44:37 +0000
Message-ID: <446541.patch.ec8c3583f25a@nixpkgs.nixlore.dev>
In-Reply-To: <446541@nixpkgs.nixlore.dev>
References: <446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446541/commits/ec8c3583f25ac020cf6870c4e0c19547d4184202
X-GitHub-Login: wav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index 2eb0e6f59016..bebed1e337d4 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -23,7 +23,7 @@ _linkPackages() {
         for x in "$src"/*/*; do
             dir=$dest/$(basename "$(dirname "$x")")
             mkdir -p "$dir"
-            if [[ ! -f "$dir/$(basename "$x")" ]]; then
+            if [[ ! -e "$dir/$(basename "$x")" ]]; then
               ln -s "$x" "$dir"/
             fi
         done
