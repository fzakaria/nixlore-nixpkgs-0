From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Wed, 17 Jun 2026 05:56:02 +0000
Message-ID: <532397.rc3425887618@nixpkgs.nixlore.dev>
In-Reply-To: <532397.patch.44f293318432@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev> <532397.patch.44f293318432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#discussion_r3425887618
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
> @@ -177,6 +176,8 @@ stdenv.mkDerivation (finalAttrs: {
>        --subst-var-by XQUARTZ_APP "$out/Applications/XQuartz.app"
>    '';
>  
> +  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [ "strictflexarrays1" ];

```suggestion
  ${if stdenv.hostPlatform.isDarwin then "hardeningDisable" else null} = [ "strictflexarrays1" ];
```
