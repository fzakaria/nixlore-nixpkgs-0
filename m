From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wheelwizard: build single project only
Date: Sat, 14 Feb 2026 20:10:48 +0000
Message-ID: <490495.rc2807869889@nixpkgs.nixlore.dev>
In-Reply-To: <490495.patch.7f57cc762666@nixpkgs.nixlore.dev>
References: <490495@nixpkgs.nixlore.dev> <490495.patch.7f57cc762666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490495#discussion_r2807869889
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
> @@ -50,7 +50,7 @@ buildDotnetModule rec {
>      runHook preInstall
>  
>      mkdir -p $out/lib/wheelwizard $out/bin
> -    cp -r WheelWizard/bin/Release/net8.0/* $out/lib/wheelwizard/
> +    cp -r WheelWizard/bin/Release/net8.0/*/* $out/lib/wheelwizard/

This is because there's now an rid-specific build dir, like `linux-x64`.
