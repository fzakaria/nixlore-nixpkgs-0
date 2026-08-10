From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-rss-feed: add full package with all features
Date: Mon, 10 Aug 2026 16:22:37 +0000
Message-ID: <551187.patch.136271742ff0@nixpkgs.nixlore.dev>
In-Reply-To: <551187@nixpkgs.nixlore.dev>
References: <551187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551187/commits/136271742ff0cbb4ba303cd370dbcbb72294346f
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f401dca1c03c..530ff46e1a54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7368,6 +7368,11 @@ with pkgs;
   inherit (mailmanPackages) mailman mailman-hyperkitty;
   mailman-web = mailmanPackages.web;
 
+  mdbook-rss-feed-full = mdbook-rss-feed.override {
+    withAtom = true;
+    withJsonFeed = true;
+  };
+
   micro-full = micro.wrapper.override {
     extraPackages = [
       wl-clipboard
