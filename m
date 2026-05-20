From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] threadcat: init at 0.1.2
Date: Wed, 20 May 2026 18:31:06 +0000
Message-ID: <513405.rc3276266832@nixpkgs.nixlore.dev>
In-Reply-To: <513405.patch.ae6a1c5699f5@nixpkgs.nixlore.dev>
References: <513405@nixpkgs.nixlore.dev> <513405.patch.ae6a1c5699f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513405#discussion_r3276266832
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/threadcat/package.nix b/pkgs/by-name/th/threadcat/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "threadcat";
> +  version = "0.1.2";
> +
> +  src = fetchFromCodeberg {
> +    owner = "blinry";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "threadcat";
```

`repo = pname` is an antipattern, see https://github.com/nix-community/nixpkgs-lint/issues/21.
