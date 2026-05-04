From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 12:44:30 +0000
Message-ID: <507754.rc3181605113@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3178285711@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3178285711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3181605113
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +    patchShebangs node_modules
> +    export HOME=$TMPDIR
> +    bun run build
> +  '';
> +
> +  doCheck = false;
> +
> +  installPhase = ''

> I figured I would have to write it out in order to add the platform-specific steps. What's the recommended approach?

Explain in the comment what happens when you don't override the `installPhase` at all. I'm guesing that at least the main Rust binary can be installed if you'd `cd src-tauri` in a `preInstall`.
