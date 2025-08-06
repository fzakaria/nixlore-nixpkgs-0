From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-addr2line: init at 0.25.0
Date: Wed, 06 Aug 2025 08:28:07 +0000
Message-ID: <431216.rc2256359019@nixpkgs.nixlore.dev>
In-Reply-To: <431216.rc2255688290@nixpkgs.nixlore.dev>
References: <431216@nixpkgs.nixlore.dev> <431216.rc2255688290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431216#discussion_r2256359019
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-addr2line/package.nix b/pkgs/by-name/ru/rust-addr2line/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rust-addr2line";
> +  version = "0.25.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "gimli-rs";
> +    repo = "addr2line";
> +    tag = version;

This won't work when someone overrides `version` e.g. like this:
```nix
mypkg.overrideAttrs (prev: {
  version = prev.version + "-patched";
  patches = (prev.patches or []) ++ [ ./my-patch.patch ];
})
```

See https://github.com/NixOS/nixpkgs/issues/310373
