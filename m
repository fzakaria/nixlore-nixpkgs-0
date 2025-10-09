From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: restrict default pie patch to known good GOARCH
Date: Thu, 09 Oct 2025 13:06:24 +0000
Message-ID: <449995.rc2416737037@nixpkgs.nixlore.dev>
In-Reply-To: <449995.patch.7b3a342260ec@nixpkgs.nixlore.dev>
References: <449995@nixpkgs.nixlore.dev> <449995.patch.7b3a342260ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449995#discussion_r2416737037
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
> @@ -24,6 +24,26 @@ let
> [...]
> +
> +  # pie by default tries to only enable pie when it's supported
> +  # using BuildModeSupported(…, "pie", …); this check isn't fully reliable
> +  # for pkgsi686Linux.go it fails in bootstrapping with
> +  # default PIE binary requires external (cgo) linking, but cgo is not enabled
> +  # despite CGO_ENABLED=1
> +  # to be safe we will restrict applying this patch to a smaller
> +  # set of known tested values

```suggestion
  # The Go toolchain tries to enable position-independent codegen (PIE) only when the platform
  # reports support (via BuildModeSupported(..., "pie", ...)).
  # 
  # That probe is not fully reliable: for example, `pkgsi686Linux.go` can fail during bootstrap
  # because the default PIE binary requires external (`cgo`) link-time support even though
  # cgo is not actually enabled at that stage (despite `CGO_ENABLED=1`).
  #
  # To avoid such breakage, limit this patch to a small set of explicitly tested platforms
  # rather than relying on the general BuildModeSupported("pie") check.
```
