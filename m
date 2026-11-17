From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pi-coding-agent: pin jiti cache to a persistent directory
Date: Tue, 17 Nov 2026 20:18:07 +0000
Message-ID: <548202.rc4605227890@nixpkgs.nixlore.dev>
In-Reply-To: <548202.patch.d4bfcd0bf536@nixpkgs.nixlore.dev>
References: <548202@nixpkgs.nixlore.dev> <548202.patch.d4bfcd0bf536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548202#discussion_r4605227890
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -51,6 +51,14 @@ buildNpmPackage (finalAttrs: {
> [...]
>    ];
>  
> +  # We pin jiti's transpile cache to a persistent dir.
> +  # The default tmpdir() that jiti uses is wiped by nix shell on each session
> +  # resulting in a cold recompile each time.
> +  postPatch = ''
> +    substituteInPlace packages/coding-agent/src/core/extensions/loader.ts \
> +      --replace-fail 'moduleCache: false,' 'moduleCache: false, fsCache: path.join(process.env.XDG_CACHE_HOME || path.join(process.env.HOME || "", ".cache"), "pi", "jiti"),'

Can we use `os.homedir()` instead of `process.env.HOME || ""`?

Also, this makes it impossible for users to set `JITI_FS_CACHE=false` and thereby disable the caching, should we consider adding some support for setting it?
