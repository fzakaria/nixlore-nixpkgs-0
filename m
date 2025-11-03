From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.25 -> 1.0.35 (built from source)
Date: Mon, 03 Nov 2025 10:44:03 +0000
Message-ID: <457816.rc2486043581@nixpkgs.nixlore.dev>
In-Reply-To: <457816.rc2485979873@nixpkgs.nixlore.dev>
References: <457816@nixpkgs.nixlore.dev> <457816.rc2485979873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457816#discussion_r2486043581
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,98 +1,173 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sst";
> +    repo = "opencode";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-2iZOw6oOrmzIKWdCe+nLjpWtRyS4YDmafjfALwWgYtE=";
> +  };
> +
> +  src-with-node_modules = stdenvNoCC.mkDerivation {

I moved `src-with-node_modules` into a `let in` block. However, I'm struggling to define an `updateScript` that updates the source version and hash, since it's defined in the `let in` block. In the main derivation I just do

```nix
  inherit (src-with-node_modules) version;
  src = src-with-node_modules;
```

which allows to remove the custom unpack phase.
