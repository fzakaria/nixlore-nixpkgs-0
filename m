From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/printing: preserve ssl certs even when stateless
Date: Tue, 30 Jun 2026 22:01:35 +0000
Message-ID: <537191.patch.a138438fb934@nixpkgs.nixlore.dev>
In-Reply-To: <537191@nixpkgs.nixlore.dev>
References: <537191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537191/commits/a138438fb9346f801240f0b15a0d443833da7885
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing to preserve SSL certs breaks the cups TOFU setup described at https://www.cups.org/doc/encryption.html, when sharing and networking between multiple instances of cups
---
 nixos/modules/services/printing/cupsd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index d98642621477..95488b33e8d3 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -426,7 +426,9 @@ in
 
       preStart =
         lib.optionalString cfg.stateless ''
-          rm -rf /var/cache/cups /var/lib/cups /var/spool/cups
+          shopt -s extglob
+          rm -rf /var/cache/cups /var/spool/cups /var/lib/cups/!(ssl)
+          shopt -u extglob
         ''
         + ''
           (umask 022 && mkdir -p /var/cache /var/lib /var/spool)
