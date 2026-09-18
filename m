From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-satellite: fix dropdown closing instantly
Date: Fri, 18 Sep 2026 05:11:52 +0000
Message-ID: <564273.rc4043989652@nixpkgs.nixlore.dev>
In-Reply-To: <564273.patch.699acb09a6ce@nixpkgs.nixlore.dev>
References: <564273@nixpkgs.nixlore.dev> <564273.patch.699acb09a6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564273#discussion_r4043989652
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
> @@ -22,6 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-Mb7jpqnrcYCfNSItIkkHpuR3YxWFxPuIBfcwNKlRBkk=";
>    };
>  
> +  patches = [
> +    # fix steam dropdowns closing instantly and unity add component not focusing
> +    (fetchpatch2 {
> +      url = "https://patch-diff.githubusercontent.com/raw/Supreeeme/xwayland-satellite/pull/494.diff";
> +      hash = "sha256-7g0eZD/XTSQjcAuGq7keAWMXj2NOKMwGFhQa3NZfnAM=";

```suggestion
      url = "https://github.com/Supreeeme/xwayland-satellite/commit/add2795134593faafce60e404a0a75df68e9ee0c.diff?full_index=1";
      hash = "sha256-/1zJYAIHC+xiVytHH5HDt83lZKLBGQQdAoS/y2ObTLc=";
```

According to https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches, when fetching patches you should not reference unstable links (such as PR diffs) and when using `fetchpatch2` you need to use the full commit hash, which you can do by adding `?full_index=1`.
