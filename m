From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: opt out of telemetry collection by default
Date: Thu, 30 Apr 2026 17:23:08 +0000
Message-ID: <515047.rc3169686987@nixpkgs.nixlore.dev>
In-Reply-To: <515047.patch.ec7f8fa48004@nixpkgs.nixlore.dev>
References: <515047@nixpkgs.nixlore.dev> <515047.patch.ec7f8fa48004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515047#discussion_r3169686987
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

Wouldn't it be better to use --set-default? That way, you wouldn't have to rebuild the entire package just to change the setting.
