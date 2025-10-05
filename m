From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openlinkhub: init
Date: Sun, 05 Oct 2025 15:32:13 +0000
Message-ID: <447973.rc2404536899@nixpkgs.nixlore.dev>
In-Reply-To: <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
References: <447973@nixpkgs.nixlore.dev> <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447973#discussion_r2404536899
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openlinkhub.nix b/nixos/modules/programs/openlinkhub.nix
> @@ -0,0 +1,52 @@
> [...]
> +            chmod -R u+w $dir
> +          fi
> +        done
> +      '';
> +      reload = "kill -s HUB $MAINPID";
> +
> +      serviceConfig = {
> +        ExecStart = lib.getExe pkg;

This one probably doesn't need to be wrapped in a shellscript either

```suggestion

      serviceConfig = {
        ExecStart = lib.getExe pkg;
        ExecReload = "kill -s HUB $MAINPID";
```
