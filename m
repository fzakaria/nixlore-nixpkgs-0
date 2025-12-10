From: "Shell Chen" <me@sorz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: prune node_modules
Date: Wed, 10 Dec 2025 12:04:33 +0000
Message-ID: <469568.patch.1995c9c3d608@nixpkgs.nixlore.dev>
In-Reply-To: <469568@nixpkgs.nixlore.dev>
References: <469568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469568/commits/1995c9c3d608541f89145d92a51279e5f198ea20
X-GitHub-Login: sorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cleanup after frontend assets compiled, then re-install
@mastodon/streaming dependencies. save ~500mb.
---
 pkgs/servers/mastodon/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
index 63cae5c19e3c..a3891b7679e4 100644
--- a/pkgs/servers/mastodon/default.nix
+++ b/pkgs/servers/mastodon/default.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation rec {
 
       bundle exec rails assets:precompile
 
+      # Install packages for streaming server while remove others
+      rm -rf node_modules/*
+      yarn workspaces focus --production @mastodon/streaming
       rm -rf node_modules/.cache
 
       # Remove workspace "package" as it contains broken symlinks
