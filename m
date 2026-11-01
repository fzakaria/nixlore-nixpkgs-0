From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: fix darwin builds and unbreak (1/4)
Date: Sun, 01 Nov 2026 22:37:44 +0000
Message-ID: <581955.rc4437649239@nixpkgs.nixlore.dev>
In-Reply-To: <581955.patch.4f9ed0d5c4f9@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev> <581955.patch.4f9ed0d5c4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955#discussion_r4437649239
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acme-dns/package.nix b/pkgs/by-name/ac/acme-dns/package.nix
> @@ -24,16 +26,22 @@ buildGoModule (finalAttrs: {
>      substituteInPlace $out/lib/systemd/system/acme-dns.service --replace-fail "/usr/local/bin/acme-dns" "$out/bin/acme-dns"
>    '';
>  
> +  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libredirect.hook ];
> +

```suggestion

```
