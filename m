From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-blf: init at 2.4.2
Date: Fri, 14 Aug 2026 06:20:34 +0000
Message-ID: <551146.rc3781538367@nixpkgs.nixlore.dev>
In-Reply-To: <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
References: <551146@nixpkgs.nixlore.dev> <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551146#discussion_r3781538367
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector-blf/package.nix b/pkgs/by-name/ve/vector-blf/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "This is a library to access Binary Log File (BLF) files from Vector Informatik";
> +    homepage = "https://github.com/Technica-Engineering/vector_blf";
> +    changelog = "https://github.com/Technica-Engineering/vector_blf/releases/tag/v${finalAttrs.version}";

Upstream has a changelog file, which would be nicer to use here instead of release notes since the latter doesn't seem to contain any information (see [example](https://github.com/Technica-Engineering/vector_blf/releases/tag/v2.4.2)).

```suggestion
    changelog = "https://github.com/Technica-Engineering/vector_blf/blob/${finalAttrs.src.rev}/CHANGELOG.md";
```

Also, note that `finalAttrs.src.rev` evaluates to `v2.4.2` when we're using a stable version and the Git commit hash when we're using unstable, which means the `meta.changelog` attribute would continue to work, whereas it wouldn't if we were to use `finalAttrs.version` (because an unstable version would be `2.4.2-unstable-...`). This is not really relevant to the change, but it's worth keeping in mind.
