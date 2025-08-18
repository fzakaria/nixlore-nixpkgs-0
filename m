From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixtool: init at 0-unstable-2025-07-07
Date: Mon, 18 Aug 2025 11:23:45 +0000
Message-ID: <428699.rc2282119274@nixpkgs.nixlore.dev>
In-Reply-To: <428699.patch.d54a67f53170@nixpkgs.nixlore.dev>
References: <428699@nixpkgs.nixlore.dev> <428699.patch.d54a67f53170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428699#discussion_r2282119274
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixtool/package.nix b/pkgs/by-name/mi/mixtool/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-RRoz5Kp/IGkUD6XVK70+k4L05rYqhkqh6LpopihyEd8=";
> +  };
> +
> +  vendorHash = "sha256-o9HNcq7XHXH/s6UthYADsktGh9NjgC1rVPbGP11Cfc0=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
    "-w"
    "-X main.version=${finalAttrs.version}"
```

Not sure if it's worth it (no version/tag upstream), but we could consider setting `main.version` similarly to how it's done in the [Makefile](https://github.com/monitoring-mixins/mixtool/blob/main/Makefile#L10).

What do you think?
