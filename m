From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Tue, 11 Aug 2026 23:29:17 +0000
Message-ID: <520557.rc3762469064@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.b10318756379@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.b10318756379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3762469064
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    RUSTFLAGS = "-C target-feature=";
> +    RUSTC_BOOTSTRAP = 1;
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    bpf-linker
> +    makeWrapper

The wrappers below only use the subset of [flags compatible with binary wrappers](https://github.com/NixOS/nixpkgs/blob/ea8a3322fa48c4ccef9e4808259e1cc93bbe025d/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh#L124).

[Binary wrappers are preferred](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper)

```suggestion
    makeBinaryWrapper
```
