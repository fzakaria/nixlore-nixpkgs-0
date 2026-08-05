From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ngrok: fix update script to update x86_64-linux
Date: Wed, 05 Aug 2026 18:03:00 +0000
Message-ID: <549615.patch.913ee663965b@nixpkgs.nixlore.dev>
In-Reply-To: <549615@nixpkgs.nixlore.dev>
References: <549615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549615/commits/913ee663965be624a208e623fa1caa7ffdcb6319
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
index ac64d8aabf8d..b050164b96eb 100755
--- a/pkgs/by-name/ng/ngrok/update.sh
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -56,7 +56,7 @@ while read -r platform; do
 
   update-source-version ngrok "$version" "$hash" "$url" --version-key="version" --ignore-same-version --ignore-same-hash --system="$platform" --source-key="sources.$platform" --file="pkgs/by-name/ng/ngrok/package.nix"
 done < <(
-  nix eval --raw --impure --expr "let pkgs = import $nixpkgs_root {}; in builtins.concatStringsSep \"\\n\" pkgs.ngrok.passthru.platforms"
+  nix eval --json .#ngrok.passthru.platforms | jq --raw-output '.[]'
 )
 
 if [[ -z "$latest_version" ]]; then
