From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] audio-share: new module and package init a v0.3.4
Date: Mon, 06 Apr 2026 08:19:47 +0000
Message-ID: <506760.rc3038546440@nixpkgs.nixlore.dev>
In-Reply-To: <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
References: <506760@nixpkgs.nixlore.dev> <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506760#discussion_r3038546440
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/audio-share.nix b/nixos/modules/services/audio/audio-share.nix
> @@ -0,0 +1,55 @@
> [...]
> +    str
> +    ;
> +in {
> +  options.services.audio-share = {
> +    enable = mkEnableOption "audio-share";
> +    package = mkPackageOption pkgs "audio-share" {};
> +    openFirewall = mkOption {
> +      description = "Open port in the firewall.";

```suggestion
      description = "Open port 65530 in the firewall.";
```
you could also use `mkEnableOption` here to elide `type = bool; default = false`
