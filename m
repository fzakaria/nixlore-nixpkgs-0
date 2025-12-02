From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with users.mutableUsers = false
Date: Tue, 02 Dec 2025 02:08:20 +0000
Message-ID: <466978.c3599848079@nixpkgs.nixlore.dev>
In-Reply-To: <466978@nixpkgs.nixlore.dev>
References: <466978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466978#issuecomment-3599848079
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error `group nixbld does not exist`
On boot luks did not accept the keys I set.
Then I enter via live iso again, manually unlock partitions, mount, do `nixos-enter` to it, at this `chroot` I see (can't remember exactly but something like)

```
[! No username found@nixos:]
```

After this I wipe everything and take new ISO, 25.11 try to install again in same way, same error, then install everything without module `modules/usersManagment.nix`.

```nix
{ config, pkgs, lib, ... }:

{
  users.mutableUsers = false;
  services.userborn.enable = true;
  users.enforceIdUniqueness = true;
  programs.gphoto2.enable = true;

  users.groups = 
    {
      media = { };
    };

  users.users =
    {
      root = 
        {
          initialPassword = 123;
        };
      myuuser = 
        {
          isNormalUser = true;
          createHome = true;
          description = "Main user";
          extraGroups = [ "wheel" "media" "camera" "video" "render" "kvm" "disk" "audio" "networkmanager" ];

          initialPassword = 123;
          #hashedPasswordFile = config.age.secrets.secret1.path;
          openssh.authorizedKeys.keys = [ "ssh-ed25519 ... myuuser@nixos" ];
        };
    };
}
```

Also without `modules/determ.nix`

```nix
{ lib, ... }:
with lib;
with builtins;
let
  userFilter = v: filterAttrs (user: opts: (opts.uid == null && opts.isSystemUser != true)) v;
  groupFilter = v: filterAttrs (group: opts: (opts.gid == null)) v;

  hexChars = listToAttrs (imap0 (i: v: {name = v; value = i;}) (stringToCharacters "0123456789abcdef"));
  hexToInt = s: foldl (a: b: a * 16 + hexChars."${b}") 0 (stringToCharacters s);

  genHash = s: (hexToInt (substring 0 8 (hashString "sha1" s))) * 65535 / 65536 + 65536;
  genId = outAttr: name: opts: opts // {"${outAttr}" = genHash name;};
  genIds = outAttr: sets: mapAttrs (genId outAttr) sets; 
in
{
  options.users.users = mkOption {
    apply = v: v // (genIds "uid" (userFilter v));
  };
  options.users.groups = mkOption {
    apply = v: v // (genIds "gid" (groupFilter v));
  };
}
```

After I remove this modules from `configuratuon.nix` run command

```sh
sudo NIX_CONFIG="experimental-features = nix-command flakes" nixos-install --flake .#hostname
```

And everything was installed without errors also its work properly after boot.
