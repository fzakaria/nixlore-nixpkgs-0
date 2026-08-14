From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bifrost: init at 2.3.2; nixos/bifrost: init
Date: Fri, 14 Aug 2026 21:26:15 +0000
Message-ID: <521236.rc3787264320@nixpkgs.nixlore.dev>
In-Reply-To: <521236.rc3753577209@nixpkgs.nixlore.dev>
References: <521236@nixpkgs.nixlore.dev> <521236.rc3753577209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521236#discussion_r3787264320
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      runHook preInstall
> +      mkdir -p "$out/ui"
> +      cp -R --no-preserve=mode,ownership,timestamps out/. "$out/ui/"
> +      runHook postInstall
> +    '';
> +  };
> +in
> +(buildGoModule.override { go = go_1_26; }) (finalAttrs: {

I applied it. The override was left over from when buildGoModule still defaulted to an older Go; it's redundant now that buildGoModule = buildGo126Module. Both bifrost and bifrost.goModules instantiate to the exact same .drv before and after, so vendorHash is unchanged.
