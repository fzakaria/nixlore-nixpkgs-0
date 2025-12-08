From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] desync: add man pages
Date: Mon, 08 Dec 2025 21:28:44 +0000
Message-ID: <469103.patch.18f5acbf7d84@nixpkgs.nixlore.dev>
In-Reply-To: <469103@nixpkgs.nixlore.dev>
References: <469103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469103/commits/18f5acbf7d8432e0a67662ce845b8cda5cf49637
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desync/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index aff7c1df66aa..66ada1106567 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -29,6 +29,9 @@ buildGoModule rec {
       --bash <($out/bin/desync completion bash) \
       --fish <($out/bin/desync completion fish) \
       --zsh <($out/bin/desync completion zsh)
+
+    mkdir -p $out/share/man/man1
+    $out/bin/desync manpage --section 1 $out/share/man/man1
   '';
 
   meta = {
