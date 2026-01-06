From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/voxinput: init at 1.0.0
Date: Tue, 06 Jan 2026 13:25:36 +0000
Message-ID: <475019.rc2664921049@nixpkgs.nixlore.dev>
In-Reply-To: <475019.patch.2c8ea428d073@nixpkgs.nixlore.dev>
References: <475019@nixpkgs.nixlore.dev> <475019.patch.2c8ea428d073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475019#discussion_r2664921049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/voxinput.nix b/nixos/modules/services/accessibility/voxinput.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart =
> +          let
> +            flags =
> +              optionals (!cfg.realtime) [ "--no-realtime" ] ++ optionals (!cfg.showStatus) [ "--no-show-status" ];
> +          in
> +          "${cfg.package}/bin/voxinput listen ${concatStringsSep " " flags}";

```suggestion
        ExecStart = "${lib.getExe cfg.package} listen ${concatStringsSep " " (optional (!cfg.realtime) "--no-realtime" ++ optional (!cfg.showStatus) "--no-show-status"}";
```
