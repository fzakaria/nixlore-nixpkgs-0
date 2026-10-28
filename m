From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.9.14 -> 0.4.9.15
Date: Wed, 28 Oct 2026 14:05:48 +0000
Message-ID: <580068.rc4401550470@nixpkgs.nixlore.dev>
In-Reply-To: <580068.patch.43bcda33bbc2@nixpkgs.nixlore.dev>
References: <580068@nixpkgs.nixlore.dev> <580068.patch.43bcda33bbc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580068#discussion_r4401550470
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
> @@ -46,11 +46,11 @@ in
> [...]
>    pname = "tor";
> -  version = "0.4.9.14";
> +  version = "0.4.9.15";
>  
>    src = fetchurl {
>      url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-GCRJrByP9DJ42ie2mwIEDhHQPQMn222RJuQZDsYjXko=";
> +    hash = "sha256-GRH1shamgU7RQ6CLvP8cbcltLKO1Bd+aIYdggKkpY/M=";

Unrelated to this, we may want to replace the hash with something like the following in the future, so one can more easily verify the signature and base16 hashes provided on dist.torproject.org:
```suggestion
    hash = builtins.convertHash {
      # Verified against dist.torproject.org.
      hash = "1911f5b216a6814ed143a08bbcff1c6dc96d2ca3b505df9a21876080a92963f3";
      hashAlgo = "sha256";
      toHashFormat = "sri";
    };
```
