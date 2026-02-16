From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Potential performance issue with nix.flake.sources
Date: Mon, 16 Feb 2026 23:10:41 +0000
Message-ID: <491202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491202
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `nix.flake.sources` added from #254405 and `nix.flake.setNixPath` option, evaluating the flake for the first time is very slow (might be exacerbated by the fact that I'm testing this in `system.build.vm`).

I compared the difference of with/without the following patch using `time nix-shell -p hello --run exit`.
```nix
diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix
index 10549999fd7b..f31775c84795 100644
--- a/nixos/modules/misc/nixpkgs-flake.nix
+++ b/nixos/modules/misc/nixpkgs-flake.nix
@@ -103,7 +103,7 @@ in
         # perhaps, to ever make that work (in order to know where the Nix expr for the system came
         # from and how to call it).
         nix.nixPath = lib.mkDefault (
-          [ "nixpkgs=flake:nixpkgs" ]
+          [ "nixpkgs=${if lib.isStorePath cfg.source then toString cfg.source else cfg.source}" ]
           ++ lib.optional config.nix.channel.enable "/nix/var/nix/profiles/per-user/root/channels"
         );
       })
```
With the patch, it takes 9 seconds the first time (fetching paths), and takes subsequently around 0.9 second.
Without the patch (current nixpkgs), it takes *82 seconds* the first time (fetching paths _and copying the nixpkgs to the store_), and takes subsequently around 0.3 second. Note that the nixpkgs path is already in the store.

The performance benefit from flake eval cache during subsequent evaluation doesn't quite justify the initial wall time. What do you think?

This is tested with the following nix code:

configuration
```nix
import ./nixos/lib/eval-config.nix {
  system = "x86_64-linux";
  modules = [
    ./nixos/modules/virtualisation/qemu-vm.nix
    (
      { pkgs, ... }:
      {
        nixpkgs.flake.source = <nixpkgs>; # this is an instance of nixpkgs already in the store from my system config
        nix.settings.experimental-features = [
          "nix-command"
          "flakes"
        ];

        # vm
        users.users.root.initialPassword = "password";
        virtualisation.diskSize = 4096;
        virtualisation.memorySize = 4096;
      }
    )
  ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491202
