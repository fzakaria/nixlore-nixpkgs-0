From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Mon, 11 Aug 2025 21:22:09 +0000
Message-ID: <432872.rc2268046096@nixpkgs.nixlore.dev>
In-Reply-To: <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2268046096
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    nativeBuildInputs = with python3Packages; [ setuptools ];
> +    deps = [ ];
> +    meta = with lib; {
> +      description = "Protocol, Buffers";
> +      homepage = "https://github.com/protocolbuffers/protobuf";
> +      license = licenses.bsd3;
> +    };
> +  };

Theses two package are already available in nixpkgs, please use them directly by importing them. If the version does not match, you may use `pythonRelaxDeps = [ ... ];`. In case this is not enough (unlikely), them you may override the package manually
