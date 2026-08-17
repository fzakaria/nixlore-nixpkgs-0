From: =?utf-8?q?Richard_St=C3=B6ckl?= <richard.stoeckl@ait.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/acme: add option to configure the failing renewal interval
Date: Mon, 17 Aug 2026 20:26:24 +0000
Message-ID: <553704.patch.e4fa43c0d4d3@nixpkgs.nixlore.dev>
In-Reply-To: <553704@nixpkgs.nixlore.dev>
References: <553704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553704/commits/e4fa43c0d4d33fd9e76c4c9ae33cfd6f168654fd
X-GitHub-Login: eiskasten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index ecc805c3cba6..77f4b4b716db 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -471,9 +471,7 @@ let
           // {
             Group = data.group;
 
-            # Let's Encrypt Failed Validation Limit allows 5 retries per hour, per account, hostname and hour.
-            # This avoids eating them all up if something is misconfigured upon the first try.
-            RestartSec = 15 * 60;
+            RestartSec = data.renewIntervalFailed;
 
             Restart = "on-failure";
 
@@ -689,6 +687,18 @@ let
           '';
         };
 
+        renewIntervalFailed = lib.mkOption {
+          type = lib.types.str;
+          inherit (defaultAndText "renewIntervalFailed" "${toString (60 * 15)}") default defaultText;
+          description = ''
+            Systemd time-span value when to retry a renewal in case the service has failed.
+            See {manpage}`systemd.time(7)`
+
+            Let's Encrypt Failed Validation Limit allows 5 retries per hour, per account, hostname and hour.
+            The default avoids eating them all up if something is misconfigured upon the first try.
+          '';
+        };
+
         renewJitter = lib.mkOption {
           type = lib.types.str;
           inherit (defaultAndText "renewJitter" "24h") default defaultText;
