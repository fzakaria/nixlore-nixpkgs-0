From: "Peter Hansson" <peter.hansson17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updatecli: fix non reproducible date in man page
Date: Sun, 06 Dec 2026 21:40:19 +0000
Message-ID: <598474.patch.7051a67554c5@nixpkgs.nixlore.dev>
In-Reply-To: <598474@nixpkgs.nixlore.dev>
References: <598474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598474/commits/7051a67554c598f993c04642d14b4496d4d4b461
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #598138
---
 pkgs/by-name/up/updatecli/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
index 164e75bbe3fc..afcfe7475631 100644
--- a/pkgs/by-name/up/updatecli/package.nix
+++ b/pkgs/by-name/up/updatecli/package.nix
@@ -53,7 +53,11 @@ buildGoLatestModule (finalAttrs: {
       --fish <($out/bin/updatecli completion fish) \
       --zsh <($out/bin/updatecli completion zsh)
 
-    $out/bin/updatecli man > updatecli.1
+    # mango embeds the current date in the man page header and ignores
+    # SOURCE_DATE_EPOCH: https://github.com/muesli/mango/issues/16
+    $out/bin/updatecli man \
+      | sed -E '0,/^\.TH/ s/"[0-9]{4}-[0-9]{2}-[0-9]{2}"/"'"$(date -u -d @$SOURCE_DATE_EPOCH +%F)"'"/' \
+      > updatecli.1
     installManPage updatecli.1
   '';
 
