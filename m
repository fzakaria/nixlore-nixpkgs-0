From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-addr2line: init at 0.25.0
Date: Wed, 06 Aug 2025 01:57:41 +0000
Message-ID: <431216.rc2255688290@nixpkgs.nixlore.dev>
In-Reply-To: <431216.patch.07b697da7f30@nixpkgs.nixlore.dev>
References: <431216@nixpkgs.nixlore.dev> <431216.patch.07b697da7f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431216#discussion_r2255688290
X-GitHub-Login: 0xda157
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

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "rust-addr2line";
  version = "0.25.0";

  src = fetchFromGitHub {
    owner = "gimli-rs";
    repo = "addr2line";
    tag = finalAttrs.version;
```
