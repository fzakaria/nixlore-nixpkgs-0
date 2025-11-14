From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-smart-release: init at 0.21.8
Date: Fri, 14 Nov 2025 08:29:09 +0000
Message-ID: <461485.rc2526446065@nixpkgs.nixlore.dev>
In-Reply-To: <461485.patch.b929862fa034@nixpkgs.nixlore.dev>
References: <461485@nixpkgs.nixlore.dev> <461485.patch.b929862fa034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461485#discussion_r2526446065
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-smart-release/package.nix b/pkgs/by-name/ca/cargo-smart-release/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cargoHash = "sha256-oFuOf7RtV0nRHk0woV11gdqw0mtFskTydC6L/cZf6JE=";
> +
> +  nativeBuildInputs = [
> +    git
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ openssl ];

```suggestion
  nativeBuildInputs = [
    pkg-config
    makeBinaryWrapper
  ];

  buildInputs = [ openssl ];
  
  postFixup = ''
    makeWrapper $out/bin/cargo-smart-release --prefix PATH : ${lib.makeBinPath [ git ]}
  '';
```

if tests require git:

```
nativeCheckInputs = [ git ];
```
