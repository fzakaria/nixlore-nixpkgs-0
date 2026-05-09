From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Sat, 09 May 2026 09:21:57 +0000
Message-ID: <505103.rc3212903028@nixpkgs.nixlore.dev>
In-Reply-To: <505103.rc3201781770@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev> <505103.rc3201781770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#discussion_r3212903028
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -24,19 +26,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
>    nativeBuildInputs = [
>      installShellFiles
>      nodejs
>    ];
>  
> +  buildInputs = [
> +    bashNonInteractive # needed for node-gyp wrapper script

You can find it at `${pnpm_11}/libexec/pnpm/dist/node-gyp-bin/node-gyp`. It was implictly patched before as we weren't using strictDeps before. Without patching it some packages failed to build, so it's definitely hooked into some package builds. Not sure how exactly though
