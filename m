From: "Etienne Lafarge" <etienne.lafarge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] davinci-resolve: fix source hash
Date: Fri, 11 Sep 2026 16:40:05 +0000
Message-ID: <562336.patch.6b41ec01b1a4@nixpkgs.nixlore.dev>
In-Reply-To: <562336@nixpkgs.nixlore.dev>
References: <562336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562336/commits/6b41ec01b1a430ae75faf96b902308eca548ed7a
X-GitHub-Login: elafarge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream Blackmagic changed the source archive for version 21.1
without bumping the version, so the fixed-output hash no longer
matches. Update it to the hash of the archive actually served.

The hash was retrieved by building the `davinci-resolve-src` fixed-output
derivation and letting Nix report the fetched archive's hash.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 26be7f99cfc8..58618dddba1d 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -80,7 +80,7 @@ let
               if studioVariant then
                 "sha256-D5RjUukwKMpULrDfMJOPsPWW9FxhQ/IUMh76u5JLytA="
               else
-                "sha256-bQ4Yag4xfIF9Fs0UVKaYFhObMsAof5n+Sy4osw35a9g=";
+                "sha256-+3SB32EHpH9/0hM3h8CrO6f7V4ZAmxUFh3P8m6QDeO0=";
 
             impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
