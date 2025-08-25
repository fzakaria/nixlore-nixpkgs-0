From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aide: move to finalAttrs
Date: Mon, 25 Aug 2025 05:44:10 +0000
Message-ID: <436661.rc2297169489@nixpkgs.nixlore.dev>
In-Reply-To: <436661.patch.6ae5c34ce692@nixpkgs.nixlore.dev>
References: <436661@nixpkgs.nixlore.dev> <436661.patch.6ae5c34ce692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436661#discussion_r2297169489
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aide/package.nix b/pkgs/by-name/ai/aide/package.nix
> @@ -14,15 +14,18 @@
> [...]
> -    url = "https://github.com/aide/aide/releases/download/v${version}/${pname}-${version}.tar.gz";
> +    # We specifically want the tar.gz, so fetchFromGitHub is not suitable here
> +    url = "https://github.com/aide/aide/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
>      sha256 = "sha256-I3YrBfRhEe3rPIoFAWyHMcAb24wfkb5IwVbDGrhedMQ=";
>    };
>  
> +  nativeBuildInputs = [ pkg-config ];
> +

a bit unnecessary swap, but you do you
