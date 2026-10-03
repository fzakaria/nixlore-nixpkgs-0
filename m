From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/monero: document keeping rpc.password out of the Nix store
Date: Sat, 03 Oct 2026 16:45:54 +0000
Message-ID: <569891.patch.f8cf1964010e@nixpkgs.nixlore.dev>
In-Reply-To: <569891@nixpkgs.nixlore.dev>
References: <569891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569891/commits/f8cf1964010e724440b6615d58e83c3bcc3a27fc
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A literal rpc.password ends up in monero.conf in the world-readable
Nix store. The module can already avoid this with environmentFile and
a placeholder; say so at the option, and add the RPC password to the
environmentFile example next to the mining address.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/networking/monero.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
index 32821ed270c6..fb17b5f7b4ec 100644
--- a/nixos/modules/services/networking/monero.nix
+++ b/nixos/modules/services/networking/monero.nix
@@ -128,6 +128,13 @@ in
         default = null;
         description = ''
           Password for RPC connections.
+
+          ::: {.warning}
+          A literal value is written to `monero.conf` in the Nix store, which is
+          world-readable. To keep the password out of the store, set this to a
+          placeholder such as `"$MONERO_RPC_PASSWORD"` and provide the value
+          through {option}`services.monero.environmentFile`.
+          :::
         '';
       };
 
@@ -241,11 +248,13 @@ in
           ```
           # In environment file:
           MINING_ADDRESS=888tNkZrPN6JsEgekjMnABU4TBzc2Dt29EPAvkRxbANsAnjyPbb3iQ1YBRk1UXcdRsiKc9dhwMVgN5S9cQUiyoogDavup3H
+          MONERO_RPC_PASSWORD=correct-horse-battery-staple
           ```
 
           ```
           # Service config
           services.monero.mining.address = "$MINING_ADDRESS";
+          services.monero.rpc.password = "$MONERO_RPC_PASSWORD";
           ```
         '';
       };
