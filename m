From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] intel-oneapi.{base,hpc}.updateScript: nix-hash -> nix hash
Date: Fri, 20 Mar 2026 22:07:12 +0000
Message-ID: <501780.patch.ae733679b84a@nixpkgs.nixlore.dev>
In-Reply-To: <501780@nixpkgs.nixlore.dev>
References: <501780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501780/commits/ae733679b84abda9b835084dd6b5656aeb8f7c72
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/intel-oneapi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
index 4ce65a951b50..bb6167d37bc7 100644
--- a/pkgs/development/libraries/intel-oneapi/default.nix
+++ b/pkgs/development/libraries/intel-oneapi/default.nix
@@ -172,7 +172,7 @@
         fi
 
         echo "The new download URL is $url, prefetching it to store" >&2
-        hash="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --quiet "$url")")"
+        hash="$(nix hash convert --hash-algo sha256 "$(nix-prefetch-url --quiet "$url")")"
 
         sed -i "s|versionYear = \".*\";|versionYear = \"$versionYear\";|" "$file"
         sed -i "s|versionMajor = \".*\";|versionMajor = \"$versionMajor\";|" "$file"
