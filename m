From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Mon, 20 Apr 2026 12:43:23 +0000
Message-ID: <507060.rc3110696438@nixpkgs.nixlore.dev>
In-Reply-To: <507060.patch.3460741a4c5f@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev> <507060.patch.3460741a4c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#discussion_r3110696438
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  patches = [
> +    # patch kloak for wlroots environments that error on 0 dimension without anchors
> +    # upstream issue: https://github.com/Whonix/kloak/issues/13
> +    (fetchpatch2 {
> +      name = "fix-wlroots-anchor-runtime-error.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/Whonix/kloak/pull/14.patch?full_index=1";

If you update the PR, this will no longer build, as the patch changed but not the hash. It is always recommended to reference the commit instead


```suggestion
      url = "https://github.com/Whonix/kloak/commit/16a46db73d2b22c426798870a8e116c0d2e5bc13.diff?full_index=1";
```
