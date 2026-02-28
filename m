From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 0.0.415 -> 0.0.420; disable auto update
Date: Sat, 28 Feb 2026 06:48:21 +0000
Message-ID: <495050.rc2867148377@nixpkgs.nixlore.dev>
In-Reply-To: <495050.patch.8deb04521ab3@nixpkgs.nixlore.dev>
References: <495050@nixpkgs.nixlore.dev> <495050.patch.8deb04521ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495050#discussion_r2867148377
X-GitHub-Login: drupol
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

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
```
