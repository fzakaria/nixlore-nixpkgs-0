From: "Reputable2722" <153411261+Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redact: fix passthru.updateScript
Date: Tue, 07 Apr 2026 16:45:52 +0000
Message-ID: <507657.patch.f5942ae4a81f@nixpkgs.nixlore.dev>
In-Reply-To: <507657@nixpkgs.nixlore.dev>
References: <507657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507657/commits/f5942ae4a81ffc831543a9261b8f6029d80c2668
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Reputable2722 <153411261+Reputable2772@users.noreply.github.com>
---
 pkgs/by-name/re/redact/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/redact/package.nix b/pkgs/by-name/re/redact/package.nix
index f54e03efa8e4..b78cc8ef5c1e 100644
--- a/pkgs/by-name/re/redact/package.nix
+++ b/pkgs/by-name/re/redact/package.nix
@@ -41,11 +41,8 @@ appimageTools.wrapType2 {
         set -eu -o pipefail
         url="$(curl -ILs -w %{url_effective} -o /dev/null https://download.redact.dev/windows)"
         version="$(echo $url | sed -n 's/.*Redact-Setup-\([0-9]\+\.[0-9]\+\.[0-9]\+\).*/\1/p')"
-        currentVersion=$(nix-instantiate --eval -E "with import ./. {}; redact.version or (lib.getVersion redact)" | tr -d '"')
-        if [[ "$version" != "$currentVersion" ]]; then
-          hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url")")
-          update-source-version redact "$version" "$hash" --print-changes
-        fi
+        hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "https://update-desktop.redact.dev/build/Redact-$version.AppImage")")
+        update-source-version redact "$version" "$hash" --print-changes --ignore-same-version
       '';
 
   meta = {
