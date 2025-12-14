From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fail2ban: load xt_multiport kernel module
Date: Sun, 14 Dec 2025 16:37:57 +0000
Message-ID: <470784.patch.3cc237dce4d1@nixpkgs.nixlore.dev>
In-Reply-To: <470784@nixpkgs.nixlore.dev>
References: <470784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470784/commits/3cc237dce4d1fab1b6df21ff71ddf9409d513616
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default ban action `iptables-multiport` needs to have the
`xt_multiport` kernel module loaded to work.

Normally this wouldn't be a problem
as it would be automatically loaded on demand,
but it's not the case when `security.lockKernelModules` is `true`.

Now we load it on boot so that it works in any case.
---
 nixos/modules/services/security/fail2ban.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index e71d04fdef9a..71eacfa93a7e 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -460,5 +460,7 @@ in
     # Benefits from verbose sshd logging to observe failed login attempts,
     # so we set that here unless the user overrode it.
     services.openssh.settings.LogLevel = lib.mkDefault "VERBOSE";
+
+    boot.kernelModules = [ "xt_multiport" ];
   };
 }
