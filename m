From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/local-content-share: init module
Date: Fri, 10 Oct 2025 00:10:37 +0000
Message-ID: <426887.rc2418223055@nixpkgs.nixlore.dev>
In-Reply-To: <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
References: <426887@nixpkgs.nixlore.dev> <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426887#discussion_r2418223055
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/local-content-share.nix b/nixos/modules/services/misc/local-content-share.nix
> @@ -0,0 +1,60 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.local-content-share = {
> +      after = ["network.target"];
> +      wantedBy = ["multi-user.target"];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;

Maybe add a name for the dynamic user.

```suggestion
        DynamicUser = true;
        User = "local-content-share";
```
