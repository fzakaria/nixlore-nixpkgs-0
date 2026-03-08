From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envfs: fix compatibility with systemd in initrd
Date: Sun, 08 Mar 2026 00:36:21 +0000
Message-ID: <494001.rc2900887544@nixpkgs.nixlore.dev>
In-Reply-To: <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
References: <494001@nixpkgs.nixlore.dev> <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494001#discussion_r2900887544
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
> @@ -36,6 +36,17 @@ let
> [...]
> +      #
> +      # Then systemd-fstab-generator canonicalizes (see
> +      # systemd-fstab-generator(8)) the symlink, resulting in a duplicate
> +      # usr-bin.mount unit.
> +      #
> +      # Since envfs already handles /bin via its bind-mount=/bin option,
> +      # disabling this fstab entry is safe.
> +      enable = !config.boot.initrd.systemd.enable;

I understand what you mean now, but unfortunately this means "Since envfs already handles /bin via its bind-mount=/bin option" cannot possibly work in this case, since you can't bind mount a directory over a symlink. You can check this near the end of the NixOS test:

```
diff --git a/nixos/tests/envfs.nix b/nixos/tests/envfs.nix
--- a/nixos/tests/envfs.nix
+++ b/nixos/tests/envfs.nix
@@ -45,5 +45,8 @@ in
     out = machine.succeed("PATH=${pkgs.bash}/bin ${bashShebang}")
     print(out)
     assert out == "OK\n"
+
+    print(machine.succeed("findmnt"))
+    print(machine.succeed("ls -l /"))
   '';
 }
```

It will show that `/bin` remains a symlink, and `/usr/bin` is mounted twice, so it doesn't actually work.

This behavior from systemd came from https://github.com/systemd/systemd/blob/main/src/shared/base-filesystem.c and https://github.com/systemd/systemd/blob/v259/src/shared/switch-root.c#L118. `git blame` points to https://github.com/systemd/systemd/commit/971ff8c78b3a7d94ed2289077f856c6988d18183, which means is intended behavior from systemd.

To prevent this from happening, we should just also make `/sysroot/bin` in the tmpfiles config below.
