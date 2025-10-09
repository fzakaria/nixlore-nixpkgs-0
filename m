From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/local-content-share: init module
Date: Thu, 09 Oct 2025 03:17:47 +0000
Message-ID: <426887.rc2415464719@nixpkgs.nixlore.dev>
In-Reply-To: <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
References: <426887@nixpkgs.nixlore.dev> <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426887#discussion_r2415464719
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/local-content-share.nix b/nixos/modules/services/misc/local-content-share.nix
> @@ -0,0 +1,51 @@
> [...]
> +  cfg = config.services.local-content-share;
> +in
> +{
> +  options.services.local-content-share = {
> +    enable = lib.mkEnableOption "Local-Content-Share";
> +
> +    package = lib.mkPackageOption pkgs "local-content-share" { };
> +

Could you add an extra option `listenAddress` here? Although the upstream example shows `--listen=:8080`, some people might not want the service to listen on all interfaces

```suggestion

    listenAddress = lib.mkOption {
      type = lib.types.str;
      default = "";
      example = "127.0.0.1";
      description = ''
        Address on which the service will be available.
        
        The service will listen on all interfaces if set to an empty string.
      '';
    };

```

And then further down:

```nix
ExecStart = "${lib.getExe' cfg.package "local-content-share"} -listen=${cfg.listenAddress}:${toString cfg.port}";
```
