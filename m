From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Fri, 26 Jun 2026 06:25:20 +0000
Message-ID: <534821.rc3479528410@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3472986686@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3472986686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3479528410
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bezel.nix b/nixos/modules/services/hardware/bezel.nix
> @@ -0,0 +1,35 @@
> [...]
> +{
> +  options.services.bezel = {
> +    enable = lib.mkEnableOption "Bezel trackpad gesture daemon";
> +    package = lib.mkPackageOption pkgs "bezel" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.user.services.bezel = {

I mean, Bezel could still be installed w/o the systemd unit or udev rules by simply using:
```nix
environment.systemPackages = [ pkgs.bezel ];
```

The udev rules could also be installed standalone (if you made them into a package like I did in my fork):
```nix
services.udev.packages = [ pkgs.bezel-udev-rules ];
```
(I also forgot to set `meta.maintainers` in the fork's udev pkg but don't have time to change it right now)

Again, I'm strongly convinced that the `programs.bezel` set should be removed, since Bezel is a daemon and doesn't contain interactive programs (however I'm open to discussion if you think otherwise).

The [Nix modules manual](https://nixos.org/manual/nixos/stable/#sect-nixos-systemd-nixos) also encourages this:
> If a module was written for a service you are interested in, you’d probably need only to use services.#name#.enable = true;.
