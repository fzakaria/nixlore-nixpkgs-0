From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Thu, 19 Nov 2026 11:03:31 +0000
Message-ID: <585360.rc4627787460@nixpkgs.nixlore.dev>
In-Reply-To: <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev> <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#discussion_r4627787460
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage_2/package.nix b/pkgs/by-name/ga/garage_2/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    libsodium
> +    sqlite
> +    zstd
> +  ];
> +
> +  checkInputs = [
> +    cacert
> +  ];

The integration tests start a garage server on localhost, which the Darwin sandbox blocks:
```suggestion
  checkInputs = [
    cacert
  ];

  __darwinAllowLocalNetworking = true;
```
