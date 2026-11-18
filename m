From: "marcelmanz" <marcelmanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pi-coding-agent: pin jiti cache to a persistent directory
Date: Wed, 18 Nov 2026 13:27:49 +0000
Message-ID: <548202.rc4614661296@nixpkgs.nixlore.dev>
In-Reply-To: <548202.rc4605227890@nixpkgs.nixlore.dev>
References: <548202@nixpkgs.nixlore.dev> <548202.rc4605227890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548202#discussion_r4614661296
X-GitHub-Login: marcelmanz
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

done in d4bfcd0bf536
