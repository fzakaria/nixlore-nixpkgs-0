From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: update webpki
Date: Fri, 23 Oct 2026 20:10:37 +0000
Message-ID: <577835.rc4363793059@nixpkgs.nixlore.dev>
In-Reply-To: <577835.patch.cb0cc2bde80e@nixpkgs.nixlore.dev>
References: <577835@nixpkgs.nixlore.dev> <577835.patch.cb0cc2bde80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577835#discussion_r4363793059
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadowsocks-rust/package.nix b/pkgs/by-name/sh/shadowsocks-rust/package.nix
> @@ -18,7 +19,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-BS6tc/ac7zewfzYvGWf+OkYjNjBwOWYTumVtQpjWHdg=";
>    };
>  
> -  cargoHash = "sha256-Qx5l6LC2KBLX9I4R/spZyPo61GzDilkgH5LBjGgVCFA=";
> +  cargoPatches = [
> +    # TODO: remove once this is merged upstream and released
> +    # https://github.com/shadowsocks/shadowsocks-rust/pull/2203
> +    (fetchpatch2 {

We are not supposed to fetch an unmerged commit, as it can get garbage collected. Vendor the patch instead.
