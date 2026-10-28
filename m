From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/warpgate: add `settings.ssh.target_handshake_timeout`
Date: Wed, 28 Oct 2026 02:20:38 +0000
Message-ID: <579895.patch.3bb4ac4af3ee@nixpkgs.nixlore.dev>
In-Reply-To: <579895@nixpkgs.nixlore.dev>
References: <579895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579895/commits/3bb4ac4af3ee8637155fe2a5bd676d59e7efdbf8
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/warpgate.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
index ce85d2a07608..c87480e2331f 100644
--- a/nixos/modules/services/security/warpgate.nix
+++ b/nixos/modules/services/security/warpgate.nix
@@ -227,6 +227,14 @@ in
                 default = null;
                 type = nullOr str;
               };
+              target_handshake_timeout = mkOption {
+                description = ''
+                  How long Warpgate wait for a target to accept the connection and complete key exchange.
+                  Covers the TCP connect (or the direct-tcpip hop through a jump host) and the SSH handshake, but not authentication. Set to `0s` to wait forever.
+                '';
+                default = "30s";
+                type = str;
+              };
             };
             http = {
               listen = mkOption {
