From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itools: fix build by regenerating config.h.in
Date: Thu, 07 May 2026 10:57:44 +0000
Message-ID: <517631.patch.9da333b41fb5@nixpkgs.nixlore.dev>
In-Reply-To: <517631@nixpkgs.nixlore.dev>
References: <517631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517631/commits/9da333b41fb5aaa107b406036493484e9b597728
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itools/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/it/itools/package.nix b/pkgs/by-name/it/itools/package.nix
index 6a54e031b05c..e56b771274ec 100644
--- a/pkgs/by-name/it/itools/package.nix
+++ b/pkgs/by-name/it/itools/package.nix
@@ -33,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-DxTZaq2SlEmy9k7iAdjctpPkk+2rIaF+xEcfXj/ERWw=";
   };
 
+  postPatch = ''
+    rm config.h.in
+  '';
+
   meta = {
     description = "Islamic command-line tools for prayer times and hijri dates";
     longDescription = ''
