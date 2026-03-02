From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 0.0.415 -> 0.0.420; disable auto update
Date: Mon, 02 Mar 2026 18:39:07 +0000
Message-ID: <495050.rc2874051402@nixpkgs.nixlore.dev>
In-Reply-To: <495050.rc2867148377@nixpkgs.nixlore.dev>
References: <495050@nixpkgs.nixlore.dev> <495050.rc2867148377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495050#discussion_r2874051402
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
> @@ -21,7 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit (srcConfig) hash;
>    };
>  
> -  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ] ++ [
> +    makeBinaryWrapper
> +  ];

Updated the ordering and applied nixfmt style
