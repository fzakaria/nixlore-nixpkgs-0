From: "Ravi Arnan" <raviarnankeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs.proxychains: fix assertion logic
Date: Mon, 31 Aug 2026 15:33:31 +0000
Message-ID: <558448.patch.6ab500f29d36@nixpkgs.nixlore.dev>
In-Reply-To: <558448@nixpkgs.nixlore.dev>
References: <558448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558448/commits/6ab500f29d3691014d5ebd5a7b0f8fd82864376b
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assertion `cfg.chain.type != "random" && cfg.chain.length == null`
rejects `type = "random"` unconditionally, because `!= "random"` is
false when type is "random", making the whole conjunction false
regardless of length. This means setting `chain.type = "random"` with
the default `chain.length = null` always fails the assertion, even
though the config file correctly handles this case by omitting the
`chain_len` line when length is null.

The only truly invalid combination is setting `chain.length` to a
non-null value without `chain.type = "random"`, which the corrected
assertion now properly rejects.

Fixes: https://github.com/NixOS/nixpkgs/issues/557400
---
 nixos/modules/programs/proxychains.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/proxychains.nix b/nixos/modules/programs/proxychains.nix
index f0c1ff977b23..b9352865d939 100644
--- a/nixos/modules/programs/proxychains.nix
+++ b/nixos/modules/programs/proxychains.nix
@@ -163,7 +163,7 @@ in
   config = lib.mkIf cfg.enable {
 
     assertions = lib.singleton {
-      assertion = cfg.chain.type != "random" && cfg.chain.length == null;
+      assertion = cfg.chain.length == null || cfg.chain.type == "random";
       message = ''
         Option `programs.proxychains.chain.length`
         only makes sense with `programs.proxychains.chain.type` = "random".
