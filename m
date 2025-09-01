From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Mon, 01 Sep 2025 21:29:45 +0000
Message-ID: <438978.rc2314585204@nixpkgs.nixlore.dev>
In-Reply-To: <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2314585204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +      mkdir -p $out/bin
> +      cp -r . $out
> +
> +      substituteInPlace $out/studio/spec/${platform}/include/config.sh --replace-fail /bin/ ""
> +      makeWrapper $out/studio/spec/${platform}/bin/estudio $out/bin/estudio \
> +        --set ISE_EIFFEL $out \
> +        --set ISE_PLATFORM ${platform} \

We should probably map the platform here via an attrset or if the binary only contains one platform, we could also just use a wildcard
