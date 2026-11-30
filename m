From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmware-guest: use fuse3 for vmblock mount
Date: Mon, 30 Nov 2026 17:30:40 +0000
Message-ID: <581265.c7286418615@nixpkgs.nixlore.dev>
In-Reply-To: <581265@nixpkgs.nixlore.dev>
References: <581265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581265#issuecomment-7286418615
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my previous issue (#536590) I was told that FUSE needs `programs.fuse.enable = true`. With that enabled, an alternative to this change would be a compatibility mount.fuse link in the fuse module. type = "fuse" here would keep working.

I am not sure if the change bellow works.

https://github.com/NixOS/nixpkgs/blob/80601a3cd40f3ba1091fcdbed62f5250c3407f9f/nixos/modules/programs/fuse.nix#L37-L40
```diff
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [
       pkgs.fuse3
+      (pkgs.runCommand "fuse-mount-helper-compat" { } ''
+        mkdir -p $out/bin
+        ln -s ${lib.getBin pkgs.fuse3}/bin/mount.fuse3 $out/bin/mount.fuse
+      '')
     ];
```
