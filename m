From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] nixos/librespeed: lib.any -> lib.elem
Date: Sun, 26 Oct 2025 11:13:05 +0000
Message-ID: <455789.patch.2ec989b32271@nixpkgs.nixlore.dev>
In-Reply-To: <455789@nixpkgs.nixlore.dev>
References: <455789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455789/commits/2ec989b32271f25780da23c634c6c9acf18e28a9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/librespeed.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
index 1ffc382a3d8e..2f7658339751 100644
--- a/nixos/modules/services/web-apps/librespeed.nix
+++ b/nixos/modules/services/web-apps/librespeed.nix
@@ -338,10 +338,10 @@ in
                 proxy_buffering off;
                 proxy_request_buffering off;
               ''
-              + lib.optionalString (lib.any (m: m.name == "brotli") config.services.nginx.additionalModules) ''
+              + lib.optionalString (lib.elem "brotli" config.services.nginx.additionalModules) ''
                 brotli off;
               ''
-              + lib.optionalString (lib.any (m: m.name == "zstd") config.services.nginx.additionalModules) ''
+              + lib.optionalString (lib.elem "zstd" config.services.nginx.additionalModules) ''
                 zstd off;
               '';
             };
