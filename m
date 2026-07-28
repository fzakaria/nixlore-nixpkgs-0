From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Tue, 28 Jul 2026 21:21:17 +0000
Message-ID: <497516.rc3669269325@nixpkgs.nixlore.dev>
In-Reply-To: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r3669269325
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    hardware.logitech.wireless.enable = true;
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.user.services.solaar = mkIf cfg.userService.enable {
> +      description = "Solaar, the open source driver for Logitech devices";
> +      wantedBy = [ "graphical-session.target" ];

i would suggest to also add this. So when terminating it also stopped/restarted.

```suggestion
      wantedBy = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
```
