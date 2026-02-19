From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: Document npmHooks and nodejs hooks
Date: Thu, 19 Feb 2026 09:54:40 +0000
Message-ID: <487075.rc2826703912@nixpkgs.nixlore.dev>
In-Reply-To: <487075.patch.240a7b8804c8@nixpkgs.nixlore.dev>
References: <487075@nixpkgs.nixlore.dev> <487075.patch.240a7b8804c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487075#discussion_r2826703912
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/npm-build-hook.section.md b/doc/hooks/npm-build-hook.section.md
> @@ -0,0 +1,93 @@
> [...]
> +  npmFlags = [
> +    "--ignore-scripts"
> +  ];
> +
> +  fetchNpmDeps = {
> +    inherit (finalAttrs) src;
> +    hash = "...";
> +  };

`fetchNpmDeps` not the key used by `npmConfigHook`.

```suggestion
  npmDeps = fetchNpmDeps {
    inherit (finalAttrs) src;
    hash = "...";
  };
```
