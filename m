From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] graalvmPackages: fix update.sh to use renamed attribute
Date: Fri, 13 Mar 2026 15:29:25 +0000
Message-ID: <499586.patch.a76256dfefe0@nixpkgs.nixlore.dev>
In-Reply-To: <499586@nixpkgs.nixlore.dev>
References: <499586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499586/commits/a76256dfefe0095d5e772504bde461604039dd7a
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

graalvmCEPackages was renamed to graalvmPackages.
---
 pkgs/development/compilers/graalvm/community-edition/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/update.sh b/pkgs/development/compilers/graalvm/community-edition/update.sh
index 65d36514bcd0..b499659965c8 100755
--- a/pkgs/development/compilers/graalvm/community-edition/update.sh
+++ b/pkgs/development/compilers/graalvm/community-edition/update.sh
@@ -43,7 +43,7 @@ declare -r -A update_urls=(
   [truffleruby]="https://api.github.com/repos/oracle/truffleruby/releases/latest"
 )
 
-current_version="$(nix-instantiate "$nixpkgs" --eval --strict -A "graalvmCEPackages.${product}.version" --json | jq -r)"
+current_version="$(nix-instantiate "$nixpkgs" --eval --strict -A "graalvmPackages.${product}.version" --json | jq -r)"
 readonly current_version
 
 if [[ -z "${VERSION:-}" ]]; then
