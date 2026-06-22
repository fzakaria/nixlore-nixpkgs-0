From: "Philipp" <philipp@trsk.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshd: PasswordAuthentication documented Match clause edge case
Date: Mon, 22 Jun 2026 16:15:05 +0000
Message-ID: <534296.patch.83695ea43991@nixpkgs.nixlore.dev>
In-Reply-To: <534296@nixpkgs.nixlore.dev>
References: <534296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534296/commits/83695ea43991c35971081f121d781eb8b04ed82e
X-GitHub-Login: findus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documented edgecase behavior when PasswordAuthentication is disabled,
but reenabled in a match-clause used in exraConfig.

another related PR: https://github.com/NixOS/nixpkgs/issues/12867
---
 nixos/modules/services/networking/ssh/sshd.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index a948cd02bc4f..a7c372f16d58 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -545,6 +545,17 @@ in
                 default = true;
                 description = ''
                   Specifies whether password authentication is allowed.
+
+                  ::: {.warning}
+                  Setting this to `false` also removes `pam_unix.so` from the
+                  generated `sshd` PAM service.
+
+                  Re-enabling password authentication for specific clients via
+                  a `Match` block in {option}`services.openssh.extraConfig` does
+                  not restore `pam_unix.so`. PAM rejects every attempt regardless
+                  of correctness. Set {option}`security.pam.services.sshd.unixAuth`
+                  to `true` explicitly to fix this.
+                  :::
                 '';
               };
               PermitRootLogin = lib.mkOption {
