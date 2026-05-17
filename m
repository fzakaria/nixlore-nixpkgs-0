From: "jacobkoziej" <jacobkoziej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boring: 0.11.7 -> 0.13.0
Date: Sun, 17 May 2026 17:04:22 +0000
Message-ID: <516657.rc3255099442@nixpkgs.nixlore.dev>
In-Reply-To: <516657.patch.f2232e218757@nixpkgs.nixlore.dev>
References: <516657@nixpkgs.nixlore.dev> <516657.patch.f2232e218757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516657#discussion_r3255099442
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
> @@ -5,30 +5,34 @@
> [...]
> +  vendorHash = "sha256-4YU0l2YhlMQzcKSMhXt3oEeCk87Yu90esiPelRs5/OQ=";
>  
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X main.version=${finalAttrs.version}"
> +    "-X internal/buildinfo.Version=${finalAttrs.version}"
> +    "-X internal/buildinfo.Commit=${builtins.substring 0 5 finalAttrs.src.hash}"

```suggestion
    "-X github.com/alebeck/boring/internal/buildinfo.Version=${finalAttrs.version}"
    "-X github.com/alebeck/boring/internal/buildinfo.Commit=${finalAttrs.src.rev}"
```

I couldn't figure out if there's a way for us to extract `module github.com/alebeck/boring` from `go.mod`. Maybe someone can help us with this?

As for the commit, I'd rather we use the full revision over the short hash (though in this case it will resolve to `refs/tags/v0.13.0` which I think is fine).
