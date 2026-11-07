From: "Sergio Idarraga Aguirre" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jaspr_cli: fix update script version regex
Date: Sat, 07 Nov 2026 05:00:06 +0000
Message-ID: <584276.patch.d1fcf6ea43e6@nixpkgs.nixlore.dev>
In-Reply-To: <584276@nixpkgs.nixlore.dev>
References: <584276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584276/commits/d1fcf6ea43e61dc785d0fefa90d5f3af416644b6
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regex used to extract the version from the upstream tags was not
anchored, so `nix-update` picked 0.24.0 out of the pre-release tag
`jaspr_cli-v0.24.0-beta.0` and then tried to fetch a `jaspr_cli-v0.24.0`
tag that does not exist.

Anchor the regex at the end and spell out the version components, so only
full stable tags such as `jaspr_cli-v0.23.5` or `jaspr_cli-v0.23.5+1`
match.
---
 pkgs/by-name/ja/jaspr_cli/update.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jaspr_cli/update.nix b/pkgs/by-name/ja/jaspr_cli/update.nix
index 8ad4ead0a7ae..98987873ec67 100644
--- a/pkgs/by-name/ja/jaspr_cli/update.nix
+++ b/pkgs/by-name/ja/jaspr_cli/update.nix
@@ -25,7 +25,9 @@ writeShellApplication {
 
     main() {
       old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
-      nix-update "$pname" --version stable --version-regex "$pname-v([0-9.]+(:?\\+[0-9]+)?)"
+      # Anchor the regex so pre-release tags such as jaspr_cli-v0.24.0-beta.0
+      # are not mistaken for the stable release 0.24.0.
+      nix-update "$pname" --version stable --version-regex "$pname-v([0-9]+\\.[0-9]+\\.[0-9]+(\\+[0-9]+)?)$"
       new_version=$(get_version)
       if [[ "$new_version" == "$old_version" ]]; then
         exit 0
