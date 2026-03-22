From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: include .inc.properties files
Date: Sun, 22 Mar 2026 18:06:34 +0000
Message-ID: <502262.patch.83d1265485f5@nixpkgs.nixlore.dev>
In-Reply-To: <502262@nixpkgs.nixlore.dev>
References: <502262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502262/commits/83d1265485f584a1f559e269ccc16a74744ec1db
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index 2a964bb1ab76..9e920cd6c140 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -40,6 +40,11 @@ rec {
     echo "patching appstrings.properties"
     find . -path '*/appstrings.properties' -exec sed -i s/Firefox/LibreWolf/ {} \;
 
+    for fn in $(find "${source}/l10n/en-US/browser/chrome/browser" -type f -name '*.inc.properties'); do
+      target_fn=$(echo "$fn" | sed "s,${source}/l10n/en-US/browser,browser/locales/en-US," | sed "s,\.inc\.properties$,.properties,")
+      cat "$fn" >> "$target_fn"
+    done
+
     for fn in $(find "${source}/l10n/en-US/browser" -type f -name '*.inc.ftl'); do
       target_fn=$(echo "$fn" | sed "s,${source}/l10n,browser/locales," | sed "s,\.inc\.ftl$,.ftl,")
       cat "$fn" >> "$target_fn"
