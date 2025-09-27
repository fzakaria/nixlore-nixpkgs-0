From: "Wassim Vitols" <wassim.vitols@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnet-sdk-setup-hook: fix case where ln fails because file exists
Date: Sat, 27 Sep 2025 04:44:36 +0000
Message-ID: <446541.patch.9fabb21bb009@nixpkgs.nixlore.dev>
In-Reply-To: <446541@nixpkgs.nixlore.dev>
References: <446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446541/commits/9fabb21bb0090ad0824c2a7e7e8d79c1bd6d2c2d
X-GitHub-Login: wav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index fc4a5ba9f315..2eb0e6f59016 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -23,7 +23,9 @@ _linkPackages() {
         for x in "$src"/*/*; do
             dir=$dest/$(basename "$(dirname "$x")")
             mkdir -p "$dir"
-            ln -s "$x" "$dir"/
+            if [[ ! -f "$dir/$(basename "$x")" ]]; then
+              ln -s "$x" "$dir"/
+            fi
         done
     )
 }
