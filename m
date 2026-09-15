From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] google-chrome: use https for Darwin src in updater
Date: Tue, 15 Sep 2026 21:19:34 +0000
Message-ID: <563712.patch.26100a45295f@nixpkgs.nixlore.dev>
In-Reply-To: <563712@nixpkgs.nixlore.dev>
References: <563712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563712/commits/26100a45295ffb5301e15014268b7e84a08d9a1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f05225e67e5c2289a08967919539d430ecd5ae5c)
---
 pkgs/by-name/go/google-chrome/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/google-chrome/update.sh b/pkgs/by-name/go/google-chrome/update.sh
index 32a897e05161..e4c027a6206b 100755
--- a/pkgs/by-name/go/google-chrome/update.sh
+++ b/pkgs/by-name/go/google-chrome/update.sh
@@ -88,7 +88,7 @@ update_darwin() {
     </request>"
 
     response="$(curl -s -X POST -H "Content-Type: text/xml" --data "$post_data" "https://tools.google.com/service/update2")"
-    url="$(echo "$response" | xmllint --xpath "string(//url[contains(@codebase, 'http://dl.google.com/release2')]/@codebase)" -)"
+    url="$(echo "$response" | xmllint --xpath "string(//url[contains(@codebase, 'https://dl.google.com/release2')]/@codebase)" -)"
     pkg="$(echo "$response" | xmllint --xpath "string(//package/@name)" -)"
     manifest_version="$(echo "$response" | xmllint --xpath "string(//manifest/@version)" -)"
 
