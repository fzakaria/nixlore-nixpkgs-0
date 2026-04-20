From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsv: init at 0.1.15
Date: Mon, 20 Apr 2026 11:22:06 +0000
Message-ID: <498803.rc3110240904@nixpkgs.nixlore.dev>
In-Reply-To: <498803.patch.c2ad7477871b@nixpkgs.nixlore.dev>
References: <498803@nixpkgs.nixlore.dev> <498803.patch.c2ad7477871b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498803#discussion_r3110240904
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsv/package.nix b/pkgs/by-name/ls/lsv/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SecretDeveloper";
> +    repo = "lsv";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Q8UCjGY1h0r61+xp8jGwDUHF/M/7lWZNw6iwZMjTiPE=";
> +  };
> +
> +  cargoHash = "sha256-o2LLUTijzCqlyoKrO+Fv6m7DneTnm+BnA8Q943Oo37E=";

Even though it builds and works fine now, the upstream still lists nightly Rust as a requirement, so they might start to use something without warning in the future. This tricks Rust into thinking it is nightly (even though we use the stable version)

https://doc.rust-lang.org/beta/unstable-book/compiler-environment-variables/RUSTC_BOOTSTRAP.html


```suggestion
  cargoHash = "sha256-o2LLUTijzCqlyoKrO+Fv6m7DneTnm+BnA8Q943Oo37E=";
  env.RUSTC_BOOTSTRAP = true;
```
