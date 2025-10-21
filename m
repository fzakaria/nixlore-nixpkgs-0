From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adjustor: init at 3.11.8
Date: Tue, 21 Oct 2025 17:21:46 +0000
Message-ID: <453542.rc2449125387@nixpkgs.nixlore.dev>
In-Reply-To: <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
References: <453542@nixpkgs.nixlore.dev> <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453542#discussion_r2449125387
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -26,35 +38,48 @@ in
> [...]
>  
> -      serviceConfig = {
> -        ExecStart = "${lib.getExe cfg.package} --user ${cfg.user}";
> -        Nice = "-12";
> -        Restart = "on-failure";
> -        RestartSec = "10";
> +        serviceConfig = {
> +          ExecStart = "${lib.getExe cfg.package} --user ${cfg.user}";

```suggestion
          ExecStart = "${lib.getExe hhdPackage} --user ${cfg.user}";
```
The hhd `serviceConfig` is still using the non overridden hhd package
