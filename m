From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claudia-statusline: init at 2.16.0
Date: Tue, 30 Dec 2025 03:34:20 +0000
Message-ID: <454990.rc2652145130@nixpkgs.nixlore.dev>
In-Reply-To: <454990.patch.08917138550d@nixpkgs.nixlore.dev>
References: <454990@nixpkgs.nixlore.dev> <454990.patch.08917138550d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454990#discussion_r2652145130
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claudia-statusline/package.nix b/pkgs/by-name/cl/claudia-statusline/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-A6BYcHsioybpLRfcHW5KeqnpISFZpMIqVWLEk3Fy6Jc=";
> +  };
> +
> +  cargoHash = "sha256-NAaTUfqhbXFBAh2GQHAFPXjGTC8MnNnTgN1uDA0lhJs=";
> +
> +  # Tests fail in sandboxed environment due to filesystem and HOME directory requirements
> +  doCheck = false;

```suggestion
  # Run tests serially to avoid races when tests modify shared environment
  checkFlags = [
    "--"
    "--test-threads=1"
  ];
```
