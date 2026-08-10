From: "twoneis" <twoneis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: fix aarch64 build
Date: Mon, 10 Aug 2026 21:07:24 +0000
Message-ID: <551136.rc3753385559@nixpkgs.nixlore.dev>
In-Reply-To: <551136.rc3751869327@nixpkgs.nixlore.dev>
References: <551136@nixpkgs.nixlore.dev> <551136.rc3751869327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551136#discussion_r3753385559
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -118,6 +116,32 @@ flutter344.buildFlutterApplication (
>                ln -s ${libwebrtc} third_party/libwebrtc
>            '';
>  
> +          installPhase = ''
> +            runHook preInstall
> +
> +            mkdir $out
> +            cp -r ./* $out/

i believe it is necessary as it fails to produce an output path without it
