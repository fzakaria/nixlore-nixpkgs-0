From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Wed, 09 Sep 2026 19:03:31 +0000
Message-ID: <552262.rc3972027030@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3844632877@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3844632877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3972027030
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +  libpulseaudio,
> +  pipewire,
> +  darwin,
> +  versionCheckHook,
> +  writableTmpDirAsHomeHook,
> +  nix-update-script,
> +  withPuppeteer ? false,
> +  withWaylandScreencast ? false,

```suggestion
  pipewireSupport ? stdenv.hostPlatform.isLinux
```

Not a blocker, but this is a bit clearer on the impact and used elsewhere in nixpkgs
