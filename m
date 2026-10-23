From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] easytier: 2.6.4 -> 2.7.0
Date: Fri, 23 Oct 2026 06:29:48 +0000
Message-ID: <575504.rc4356780584@nixpkgs.nixlore.dev>
In-Reply-To: <575504.patch.ffa068ad2450@nixpkgs.nixlore.dev>
References: <575504@nixpkgs.nixlore.dev> <575504.patch.ffa068ad2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575504#discussion_r4356780584
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
> @@ -17,16 +17,25 @@
> [...]
>  
> -  cargoHash = "sha256-c+rOjokrL0U63s1CMfy6KlGI7VoSmtxuQjBNDAagSdg=";
> +  cargoHash = "sha256-/dVCPkDGgvDEUnCb1EfH2Y0Yn48h4mYuUben0GNwvoo=";
> +
> +  patches = [
> +    # `dep:` in easytier-core drops the implicit `smoltcp` feature that
> +    # cargo-auditable expects; see rust-secure-code/cargo-auditable#124.
> +    ./0001-restore-implicit-smoltcp-feature.patch

Please use `fetchpatch2` with the merged commit https://github.com/Tomatosky/EasyTier/commit/6d9adc4fb92329804571d5d204b916628df9b9c4


```suggestion
    # TODO: remove after next release
    (fetchpatch2 {
      name = "expose-smoltcp-feature.patch";
      url = "https://github.com/EasyTier/EasyTier/commit/3a0acccf46eff19c88d372a4b06749eccc9fa708.patch?full_index=1";
      hash = "sha256-tV7TtBF8WPmVnVYp7KiaS8Ek48Y/6BmRSICF38Q2ESc=";
    })
```
