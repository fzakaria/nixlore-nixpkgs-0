From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/meilisearch: remove redundant package setting
Date: Sun, 09 Nov 2025 21:55:47 +0000
Message-ID: <460170.patch.577a8e8d5210@nixpkgs.nixlore.dev>
In-Reply-To: <460170@nixpkgs.nixlore.dev>
References: <460170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460170/commits/577a8e8d521090ef0a763eac4055a2a90db4184e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `services.meilisearch.package` option already defaults to
`pkgs.meilisearch`, due to the nature of `mkPackageOption`.
---
 nixos/modules/services/search/meilisearch.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index 1c335d8591ed..d58ed0f7c7e4 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -182,8 +182,6 @@ in
       no_analytics = lib.mkDefault true;
     };
 
-    services.meilisearch.package = lib.mkDefault pkgs.meilisearch;
-
     # used to restore dumps
     environment.systemPackages = [ cfg.package ];
 
