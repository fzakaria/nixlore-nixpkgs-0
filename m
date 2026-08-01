From: "dniku" <spinner_eardrum721@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deluge: fix certificate generation with PyOpenSSL 26
Date: Sat, 01 Aug 2026 10:07:00 +0000
Message-ID: <548035.patch.e5028d4f5b48@nixpkgs.nixlore.dev>
In-Reply-To: <548035@nixpkgs.nixlore.dev>
References: <548035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548035/commits/e5028d4f5b48cf75ca6a5c9ad9b22dfa51dfd503
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyOpenSSL 26 removed X509Req, causing deluged to fail while generating TLS certificates for a fresh configuration. Backport the proposed upstream fix using cryptography.

https://github.com/deluge-torrent/deluge/pull/514

Assisted-by: OpenAI Codex (gpt-5.6-sol-xhigh)
---
 pkgs/applications/networking/p2p/deluge/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 61cf8e96cfab..6c08c8624e89 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch,
   fetchurl,
   intltool,
   libtorrent-rasterbar,
@@ -30,12 +31,21 @@ let
         hash = "sha256-ubonK1ukKq8caU5sKWKKuBbMGnAKN7rAiqy1JXFgas0=";
       };
 
+      patches = [
+        (fetchpatch {
+          name = "deluge-replace-pyopenssl-certificate-generation.patch";
+          url = "https://github.com/deluge-torrent/deluge/commit/b763626ce88f9f9b82616de0a29087fde6d8828f.patch";
+          hash = "sha256-EtHcdZU1nCmLFrZiysoazRu9657NnuIbFdwRMhAWjI0=";
+        })
+      ];
+
       propagatedBuildInputs =
         with pypkgs;
         [
           twisted
           mako
           chardet
+          cryptography
           pyxdg
           pyopenssl
           service-identity
