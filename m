From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Wed, 29 Jul 2026 00:37:26 +0000
Message-ID: <491344.rc3670136398@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3670136398
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +      MattSturgeon
> +    ];
> +    longDescription = ''
> +      Vortex's native Linux build is pre-alpha software. It lacks some of the
> +      features available in the Windows build, including complete Wine/Proton
> +      integration and portal-backed file pickers. The ArcTool and QuickBMS
> +      integrations are omitted because upstream does not provide versioned
> +      artifacts for their bundled Windows executables.

Nit: markdown docs should typically follow Nixpkgs' [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) rule.


```suggestion
      Vortex's native Linux build is pre-alpha software.
      It currently lacks some of the features available in the Windows build, including complete Wine/Proton integration and portal-backed file pickers.
      The ArcTool and QuickBMS integrations are omitted because upstream does not provide versioned artifacts for their bundled Windows executables.
```

----

Also, I'm not sure

> The ArcTool and QuickBMS integrations are omitted because upstream does not provide versioned artifacts for their bundled Windows executables.

needs to be mentioned, and maybe

> It currently lacks some of the features available in the Windows build, including complete Wine/Proton integration and portal-backed file pickers.

could be more general, to avoid needing close maintenance?

How about just saying something like "Linux support is currently unsupported and considered experimental upstream. Several core features are not yet available"?

I wonder if this even justifies using the new `meta.problems` feature?
