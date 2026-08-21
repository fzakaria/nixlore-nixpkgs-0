From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: retry a failed order instead of waiting for the daily timer
Date: Fri, 21 Aug 2026 09:47:25 +0000
Message-ID: <555001.patch.7902046ad24a@nixpkgs.nixlore.dev>
In-Reply-To: <555001@nixpkgs.nixlore.dev>
References: <555001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555001/commits/7902046ad24aa78fcb40ffd24c170e81eea0a53c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `security.acme`'s `Restart = "on-failure";`, fixing its `RestartSec`.

Assisted-by: Claude:claude-opus-5
---
 nixos/modules/security/acme/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 7bce714b2a0b..f056c0d6768f 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -471,6 +471,9 @@ let
           // {
             Group = data.group;
 
+            # Retry on failure rather than leaving the self-signed fallback for a day
+            Restart = "on-failure";
+
             # Let's Encrypt Failed Validation Limit allows 5 retries per hour, per account, hostname and hour.
             # This avoids eating them all up if something is misconfigured upon the first try.
             RestartSec = 15 * 60;
