From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio-headless: set pname and version
Date: Wed, 18 Feb 2026 15:13:34 +0000
Message-ID: <491679.rc2822842458@nixpkgs.nixlore.dev>
In-Reply-To: <491679.patch.255a93773914@nixpkgs.nixlore.dev>
References: <491679@nixpkgs.nixlore.dev> <491679.patch.255a93773914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491679#discussion_r2822842458
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawio-headless/package.nix b/pkgs/by-name/dr/drawio-headless/package.nix
> @@ -8,6 +8,9 @@
>  
>  writeTextFile {
>    name = "${drawio.pname}-headless-${drawio.version}";
> +  derivationArgs = {
> +    inherit (drawio) pname version;
> +  };

It would make more sense to make `writeTextFile` take `pname` and `version` arguments, right?  Otherwise you're going to have to repeat this all over the place.
