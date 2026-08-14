From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashd: init at v0.2.3
Date: Fri, 14 Aug 2026 13:41:16 +0000
Message-ID: <552110.rc3784158364@nixpkgs.nixlore.dev>
In-Reply-To: <552110.patch.7ed772560b13@nixpkgs.nixlore.dev>
References: <552110@nixpkgs.nixlore.dev> <552110.patch.7ed772560b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552110#discussion_r3784158364
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashd/package.nix b/pkgs/by-name/ba/bashd/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "bashd";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-KTfoOEdgPWVe/1HQnBsTOzhZDK1DP5NRiJewTh+DGmg=";
> +  };
> +
> +  vendorHash = "sha256-B4szacVckxUeF0xndHX3T6FnGTF0BkGo9k8uZUWURVM=";
> +
> +  nativeBuildInputs = [ makeWrapper ];

`makeBinaryWrapper` and `makeWrapper` are mostly identical and `makeBinaryWrapper` should be prefered where it is usable.
```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];
```
