From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.3.0
Date: Tue, 06 Jan 2026 18:31:57 +0000
Message-ID: <477422.rc2665890461@nixpkgs.nixlore.dev>
In-Reply-To: <477422.patch.b77c563ed641@nixpkgs.nixlore.dev>
References: <477422@nixpkgs.nixlore.dev> <477422.patch.b77c563ed641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477422#discussion_r2665890461
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -18,20 +18,20 @@
> [...]
> -    hash = "sha256-3vXJnLqQz60Sq1A8lLW0x6xAoN3DneFYVsaHAD0nzng=";
> +    hash = "sha256-6VfoT8Rw2c46ugSpW1IHJPSHTWnphNn0MG1XDhrPeBg=";
>    };
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_10;
>      fetcherVersion = 2;

A newer version improves the size of the dependencies with zstd compression, currently it takes up 4G. For another package this decreased the size by 5-6 times. After this, you need to regenerate the hash below.
```suggestion
    fetcherVersion = 3;
```
