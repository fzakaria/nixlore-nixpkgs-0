From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krelay: 0.2.0 -> 0.2.2
Date: Sat, 28 Nov 2026 18:43:19 +0000
Message-ID: <594525.rc4728351052@nixpkgs.nixlore.dev>
In-Reply-To: <594525.patch.17279d4268b8@nixpkgs.nixlore.dev>
References: <594525@nixpkgs.nixlore.dev> <594525.patch.17279d4268b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594525#discussion_r4728351052
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krelay/package.nix b/pkgs/by-name/kr/krelay/package.nix
> @@ -6,16 +6,16 @@
> [...]
> -    hash = "sha256-EFdirFxBsAmXPrk9wEz6x+1T90wDrWnXuxOz2+dNpY0=";
> +    hash = "sha256-SEfloaqNPXlvNm3xQXJWzgWbL6V3lb27ua/7WjGdkIk=";
>    };
>  
> -  vendorHash = "sha256-IooNsDlXcZt3NLj8CLh1XgxduqalAizSXI6/a71nNlk=";
> +  vendorHash = "sha256-55wT7jMZyDJs8FKl23/OIlyQgfiXVhjrOVjeYyVunFI=";
>  
>    subPackages = [ "cmd/client" ];

The UDP forwarder test added in 0.2.1 binds `127.0.0.1`, which the darwin sandbox denies (`listen udp 127.0.0.1:0: bind: operation not permitted`).

```suggestion
  subPackages = [ "cmd/client" ];

  __darwinAllowLocalNetworking = true;
```
