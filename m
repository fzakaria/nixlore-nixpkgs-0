From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: opt out of telemetry collection by default
Date: Thu, 30 Apr 2026 18:23:48 +0000
Message-ID: <515047.rc3170026944@nixpkgs.nixlore.dev>
In-Reply-To: <515047.rc3169686987@nixpkgs.nixlore.dev>
References: <515047@nixpkgs.nixlore.dev> <515047.rc3169686987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515047#discussion_r3170026944
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
> @@ -35,6 +39,10 @@ buildGoModule (finalAttrs: {
>      runHook preInstall
>      install -Dm755 bin/gh -t $out/bin
>    ''
> +  + lib.optionalString (!enableTelemetry) ''
> +    wrapProgram $out/bin/gh \
> +      --set GH_TELEMETRY false

Instead of using `.override`, the user could change the behavior at runtime by setting `GH_TELEMETRY` themselves and avoiding a rebuild of the package.
