From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somo: 1.1.0 -> 1.3.0
Date: Mon, 15 Sep 2025 22:04:14 +0000
Message-ID: <439590.rc2350221594@nixpkgs.nixlore.dev>
In-Reply-To: <439590.rc2319977497@nixpkgs.nixlore.dev>
References: <439590@nixpkgs.nixlore.dev> <439590.rc2319977497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439590#discussion_r2350221594
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
> @@ -4,22 +4,28 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-e3NrEfbWz6h9q4TJnn8jnRmMJbeaEc4Yo3hFlaRLzzQ=";
> +  cargoHash = "sha256-xlAdEo11UV1Y49D1LjxH5Oykf/RUoe1w6ZcQpGhfqkk=";
> +
> +  postPatch = ''
> +    substituteInPlace src/services.rs \
> +      --replace-fail '"/etc/services"' '"${iana-etc}/etc/services"'

Is it possible to patch it to use it during the checkPhase only? If not consider using `passthru.tests.something = finalAttrs.finalPackage.overrideAttrs` to do the patch and run the tests.
