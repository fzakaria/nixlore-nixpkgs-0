From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Fri, 29 May 2026 23:51:06 +0000
Message-ID: <513796.rc3327460403@nixpkgs.nixlore.dev>
In-Reply-To: <513796.patch.701d8bd46b52@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev> <513796.patch.701d8bd46b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#discussion_r3327460403
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/json2x/package.nix b/pkgs/pkgs-lib/formats/json2x/package.nix
> @@ -0,0 +1,19 @@
> +{
> +  lib,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "json2x";
> +  version = "0.1.0";

Since we have `Cargo.toml` vendored in-tree, we could have `let info = lib.importTOML ./Cargo.toml; in` and inherit its name and/or version info, meaning we have fewer moving parts.

That said, I expect these will probably never change(?)
