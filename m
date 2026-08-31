From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij: Add zellij-no-web overwrite
Date: Mon, 31 Aug 2026 06:30:51 +0000
Message-ID: <558259.patch.24916c1e6948@nixpkgs.nixlore.dev>
In-Reply-To: <558259@nixpkgs.nixlore.dev>
References: <558259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558259/commits/24916c1e69486e0da5366cbd49c2b2f2ddb26aed
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #552794 we discussed that we might want to have an attribute
`zellij-no-web` which is exposed by nixpkgs, so that users can use that
for their normal zellij installation if they do not want to have that
web capability compiled into the binary on their system.

With this patch, we expose this variant, which now gets build for
nixpkgs and put into the cache.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd63a7caf33f..a5c50f1a2e02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3051,6 +3051,10 @@ with pkgs;
     nvidiaSupport = true;
   };
 
+  zellij-no-web = zellij.override {
+    zellij-unwrapped = zellij-unwrapped.override { withWebServer = false; };
+  };
+
   zellijPlugins = recurseIntoAttrs (callPackage ../by-name/ze/zellij/plugins { });
 
   zstd = callPackage ../tools/compression/zstd {
