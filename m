From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: don't fall through to unix for failed systemd_home auth
Date: Thu, 19 Mar 2026 23:43:37 +0000
Message-ID: <501459.patch.00842b42cec5@nixpkgs.nixlore.dev>
In-Reply-To: <501459@nixpkgs.nixlore.dev>
References: <501459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501459/commits/00842b42cec5676753cfe973d102a071119dfbbf
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the [upstream example config][1], prevents fatal homed errors
(e.g. wrong password for a homed user) from falling through to pam_unix,
and also makes sure if homed succeeds, it skips pam_unix.

[1]: https://github.com/systemd/systemd/commit/9a4f9e84c4ba79f39c7f5ab4b4d1a099a7496d52
---
 nixos/modules/security/pam.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 9f5ad83e0746..6b764b2fb30c 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -807,7 +807,7 @@ let
               {
                 name = "systemd_home";
                 enable = config.services.homed.enable;
-                control = "sufficient";
+                control = "[success=done authtok_expired=bad new_authtok_reqd=bad maxtries=bad acct_expired=bad default=ignore]";
                 modulePath = "${config.systemd.package}/lib/security/pam_systemd_home.so";
               }
               # The required pam_unix.so module has to come after all the sufficient modules
@@ -1009,7 +1009,7 @@ let
                     {
                       name = "systemd_home-early";
                       enable = config.services.homed.enable;
-                      control = "optional";
+                      control = "[success=1 authtok_err=bad perm_denied=bad maxtries=bad default=ignore]";
                       modulePath = "${config.systemd.package}/lib/security/pam_systemd_home.so";
                     }
                     {
@@ -1107,7 +1107,7 @@ let
                 {
                   name = "systemd_home";
                   enable = config.services.homed.enable;
-                  control = "sufficient";
+                  control = "[success=done authtok_err=bad perm_denied=bad maxtries=bad default=ignore]";
                   modulePath = "${config.systemd.package}/lib/security/pam_systemd_home.so";
                 }
                 {
