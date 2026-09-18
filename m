From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] bats.libraries: run tests, update bats-detik
Date: Fri, 18 Sep 2026 20:26:19 +0000
Message-ID: <564706.rc4050438640@nixpkgs.nixlore.dev>
In-Reply-To: <564706.patch.7ae571586284@nixpkgs.nixlore.dev>
References: <564706@nixpkgs.nixlore.dev> <564706.patch.7ae571586284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564706#discussion_r4050438640
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
> @@ -156,50 +160,78 @@ resholve.mkDerivation (finalAttrs: {
> [...]
> +      ];
> +
> +      checkPhase = ''
> +        ${library.testPatch or ""}
> +
> +        echo global test patch for lib/*.bash test*/*.*
> +        grep -n '/var/tmp' lib/*.bash test*/*.* || echo no "/var/tmp" hits1
> +        grep -n '/tmp/' lib/*.bash test*/*.* || echo no "/tmp/" hits1

This is just chatty debug for now to make clear what these ~global patches below are actually patching.

The main problem is hardcoded /tmp/ paths causing test breaks.
