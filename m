From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniupnpd: enable IGDv2 support
Date: Sat, 07 Feb 2026 22:02:54 +0000
Message-ID: <488104.patch.3e2552d8e4dc@nixpkgs.nixlore.dev>
In-Reply-To: <488104@nixpkgs.nixlore.dev>
References: <488104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488104/commits/3e2552d8e4dcd5572136f383a4027e9f30c50722
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for IPv6 pinholing. The internet will tell you that this
breaks Microsoft clients, but miniupnpd is actually smart and will
automatically detect Microsoft User-Agents and pretend to be IGDv1.

Yay Windows.
---
 pkgs/tools/networking/miniupnpd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/miniupnpd/default.nix b/pkgs/tools/networking/miniupnpd/default.nix
index 913b123cc9bb..6f9b25a62681 100644
--- a/pkgs/tools/networking/miniupnpd/default.nix
+++ b/pkgs/tools/networking/miniupnpd/default.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
     "--firewall=${firewall}"
     # allow using various config options
     "--ipv6"
+    "--igd2"
     "--leasefile"
     "--regex"
     "--vendorcfg"
