From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wpa_supplicant: ignore shellcheck nitpick
Date: Tue, 25 Nov 2025 21:45:30 +0000
Message-ID: <465068.patch.31b1f0782db5@nixpkgs.nixlore.dev>
In-Reply-To: <465068@nixpkgs.nixlore.dev>
References: <465068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465068/commits/31b1f0782db5cd0b2e8951ddc39bd808676daf4d
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can occur if one enables `systemd.enableStrictShellChecks`.

Shellcheck itself writes on this notice that one should use arrays in
this situation. I tried to do that, but the curly braces with nix
variable expansion gets boring very quickly. As such, we just ignore
this nitpick, as the use is reasonable here.
https://www.shellcheck.net/wiki/SC2086

Also enable `enableStrictShellChecks` to avoid regressing.
---
 nixos/modules/services/networking/wpa_supplicant.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 79bba0314d84..5bcc5e5c38d8 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -183,8 +183,10 @@ let
         }
 
         # finally start daemon
+        # shellcheck disable=SC2086
         exec wpa_supplicant $args
       '';
+      enableStrictShellChecks = true;
     };
 
   systemctl = "/run/current-system/systemd/bin/systemctl";
