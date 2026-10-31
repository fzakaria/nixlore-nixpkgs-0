From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.certbot-dns-cloudflare: unbreak
Date: Sat, 31 Oct 2026 22:05:50 +0000
Message-ID: <581554.patch.d9eaa1b1b0fb@nixpkgs.nixlore.dev>
In-Reply-To: <581554@nixpkgs.nixlore.dev>
References: <581554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581554/commits/d9eaa1b1b0fb8e1d5fa0ccec39ac7e95623f2a9e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved to cloudflare>=4.0 (certbot/certbot#10182), and nixpkgs
has cloudflare 5.9.0, so the plugin builds and its tests pass again.
---
 .../python-modules/certbot-dns-cloudflare/default.nix           | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix b/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
index d9a162774bac..8690df293e68 100644
--- a/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
@@ -34,7 +34,5 @@ buildPythonPackage rec {
 
   meta = certbot.meta // {
     description = "Cloudflare DNS Authenticator plugin for Certbot";
-    # https://github.com/certbot/certbot/pull/10182
-    broken = true;
   };
 }
