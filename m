From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayshot: add shell completions
Date: Thu, 09 Jul 2026 01:32:17 +0000
Message-ID: <539714.rc3548246366@nixpkgs.nixlore.dev>
In-Reply-To: <539714.patch.7de9bafb301a@nixpkgs.nixlore.dev>
References: <539714@nixpkgs.nixlore.dev> <539714.patch.7de9bafb301a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539714#discussion_r3548246366
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
> @@ -30,6 +34,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>    cargoHash = "sha256-J7ZKWx258bBCNBd061aCeKgTdcWMUF4yzAiIa9l8ZRA=";
>  
> +  postInstall = ''

You forgot to put the guard on like in [many other packages](https://github.com/NixOS/nixpkgs/blob/016e252b34f6f97b229df4dab840add1be66c3e0/pkgs/tools/security/rekor/default.nix#L56) for shell completions:
```nix
lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
```
