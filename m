From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuvio: init at 0.1.25-alpha
Date: Mon, 28 Sep 2026 00:26:38 +0000
Message-ID: <563138.rc4117614340@nixpkgs.nixlore.dev>
In-Reply-To: <563138.rc4115706694@nixpkgs.nixlore.dev>
References: <563138@nixpkgs.nixlore.dev> <563138.rc4115706694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563138#discussion_r4117614340
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio/package.nix b/pkgs/by-name/nu/nuvio/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +    libxcomposite.dev
> +    libxext.dev
> +    file
> +  ]
> +  ++ runtimeLibs
> +  ++ gstPlugins;
> +
> +  # Upstream tests need a display server / Android emulator; nothing runnable headless.

We can make it work, but it needs a fair bit of extra setup (Xvfb, a writable Skiko data dir, libs on the loader path, plus the test-only deps pinned in deps.json).
The flag also defaults to false, and most similar packages leave it off — the closest Compose-desktop ones do.
If you feel strongly about it, happy to add it. But it's a very active alpha, so every bump would mean re-resolving test deps and fixing whatever broke mid-release — I'd rather keep it off for now so I can maintain the package actively without having to worry about test fixes.
