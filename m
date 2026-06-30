From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Tue, 30 Jun 2026 18:39:34 +0000
Message-ID: <536604.rc3501073859@nixpkgs.nixlore.dev>
In-Reply-To: <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3501073859
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
> @@ -3,84 +3,69 @@
> [...]
>  
> -      runHook postInstall
> -    '';
> +        runHook postInstall
> +      '';
>  
> -    inherit doCheck;
> +      doCheck = checkPhase != "";

issue (blocking): keep `doCheck` overridable

`doCheck = checkPhase != ""` ignores a caller's `doCheck = false`. The previous helper preserved that escape hatch.

```suggestion
      inherit doCheck;
```
