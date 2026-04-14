From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 20:56:25 +0000
Message-ID: <497465.rc3082465704@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3082465704
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,255 @@
> [...]
> +      buildPackages.bun
> +      buildPackages.copyDesktopItems
> +      buildPackages.installShellFiles
> +      buildPackages.makeBinaryWrapper
> +      buildPackages.node-gyp
> +      buildPackages.nodejs
> +      buildPackages.python3
> +      buildPackages.writableTmpDirAsHomeHook

I see you were trying to cross-compile this for Darwin
https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4182047104

Please don't try that; this is not an intended use case. Packages for Darwin are compiled on Darwin machines. Cross-compilation doesn't make sense here and would complicate the build. If you are not confident in your ability to support Darwin - don't support it. You can ensure that it builds though and that is good enough

You should revert all of the changes you tried to do for cross-compilation (in particular, using `buildPackages`)
