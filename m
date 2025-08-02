From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdwatch: init at 0.1.11
Date: Sat, 02 Aug 2025 16:59:16 +0000
Message-ID: <430406.rc2249322699@nixpkgs.nixlore.dev>
In-Reply-To: <430406.patch.26bde9126b41@nixpkgs.nixlore.dev>
References: <430406@nixpkgs.nixlore.dev> <430406.patch.26bde9126b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430406#discussion_r2249322699
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdwatch/package.nix b/pkgs/by-name/md/mdwatch/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "mdwatch";
> +  version = "0.1.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "santoshxshrestha";
> +    repo = "mdwatch";
> +    rev = "v${version}";

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "mdwatch";
  version = "0.1.11";

  src = fetchFromGitHub {
    owner = "santoshxshrestha";
    repo = "mdwatch";
    rev = "v${finalAttrs.version}";
```
