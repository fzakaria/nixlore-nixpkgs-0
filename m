From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: fix apparmor profile by adding crc32c
Date: Mon, 16 Feb 2026 06:40:36 +0000
Message-ID: <490945.patch.0b58f2093028@nixpkgs.nixlore.dev>
In-Reply-To: <490945@nixpkgs.nixlore.dev>
References: <490945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490945/commits/0b58f209302895f4174d9a3a815dbc11e8ce9369
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upgrade to 4.1.0 (commit d3f0b664a1) added crc32c to buildInputs,
but not to the apparmor closure. however, `transmission-daemon` links
against crc32c dynamically, so crc32c needs to be in the closure else
the binary will fail under apparmor:

> transmission-daemon: error while loading shared libraries: libcrc32c.so.1
---
 pkgs/applications/networking/p2p/transmission/4.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 98594f6bc78a..518bce1933be 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -48,6 +48,7 @@ let
 
   apparmorRules = apparmorRulesFromClosure { name = "transmission-daemon"; } (
     [
+      crc32c
       curl
       libdeflate
       libevent
