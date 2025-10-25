From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vecstore: init at 0.1.0-unstable-2026-09-01
Date: Sat, 25 Oct 2025 08:41:58 +0000
Message-ID: <454087.rc2462668326@nixpkgs.nixlore.dev>
In-Reply-To: <454087.patch.d3a89ecd8ef7@nixpkgs.nixlore.dev>
References: <454087@nixpkgs.nixlore.dev> <454087.patch.d3a89ecd8ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454087#discussion_r2462668326
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vecstore/package.nix b/pkgs/by-name/ve/vecstore/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cargoHash = "sha256-REPLACE_WITH_ACTUAL_CARGO_HASH";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    protobuf
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
```
