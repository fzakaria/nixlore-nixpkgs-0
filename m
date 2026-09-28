From: "Pablo Fraile Alonso" <pablo@pablofraile.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] facter: use system string in debug tools
Date: Mon, 28 Sep 2026 12:32:54 +0000
Message-ID: <567859.patch.f74866795182@nixpkgs.nixlore.dev>
In-Reply-To: <567859@nixpkgs.nixlore.dev>
References: <567859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567859/commits/f74866795182f637c5468c47d4b56ad1983f2601
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs.hostPlatform` has long been declared as:

```nix
type = lib.types.either lib.types.str lib.types.attrs;
apply = lib.systems.elaborate;
```

Older versions of the module system handled `types.either` permissively
when definitions mixed the two allowed types. Therefore, definitions such
as:

```nix
nixpkgs.hostPlatform = "x86_64-linux";
```

and:

```nix
nixpkgs.hostPlatform = { system = "x86_64-linux"; ... };
```

could coexist.

The newer module-system implementation makes `types.either` strict when
merging definitions of different types (since nixpkgs 26.05).

The facter debug configuration assigned the already elaborated
`config.nixpkgs.hostPlatform` attribute set to
`hardware.facter.report.system`. This was then fed back into
`nixpkgs.hostPlatform`, causing an attribute-set definition to be merged
with existing string definitions.

Use `config.nixpkgs.hostPlatform.system` instead, keeping
`hardware.facter.report.system` a system string.

This restores evaluation of the nixos-facter debug tools, for example:

```console
nix build .#nixosConfigurations.<hostname>.config.hardware.facter.debug.nix-diff
```
---
 nixos/modules/hardware/facter/debug.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/facter/debug.nix b/nixos/modules/hardware/facter/debug.nix
index 810a6abbcd9e..72f7e9950f0f 100644
--- a/nixos/modules/hardware/facter/debug.nix
+++ b/nixos/modules/hardware/facter/debug.nix
@@ -39,7 +39,7 @@
         {
           # we 'disable' facter by overriding the report and setting it to empty with one caveat: hostPlatform
           config.hardware.facter.report = lib.mkForce {
-            system = config.nixpkgs.hostPlatform;
+            inherit (config.nixpkgs.hostPlatform) system;
           };
         }
       ];
