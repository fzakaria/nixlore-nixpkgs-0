From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: migrate to rfc42-style settings
Date: Mon, 27 Oct 2025 15:29:35 +0000
Message-ID: <448955.rc2466125973@nixpkgs.nixlore.dev>
In-Reply-To: <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
References: <448955@nixpkgs.nixlore.dev> <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448955#discussion_r2466125973
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -80,6 +119,17 @@ in
>    };
>    config = lib.mkMerge [
>      (lib.mkIf cfg.enable {
> +      assertions = [
> +        {
> +          assertion = lib.xor (cfg.settings != { }) (cfg.config != "");
> +          message = "services.sssd.settings and services.sssd.config are mutubably exclusive";

```suggestion
          message = "services.sssd.settings and services.sssd.config are mutually exclusive";
```
