From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] importNpmLock: workspace support
Date: Mon, 25 May 2026 05:11:48 +0000
Message-ID: <522939.rc3296188325@nixpkgs.nixlore.dev>
In-Reply-To: <522939.patch.e4737f9bc4a9@nixpkgs.nixlore.dev>
References: <522939@nixpkgs.nixlore.dev> <522939.patch.e4737f9bc4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522939#discussion_r3296188325
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -190,6 +190,7 @@ lib.fix (self: {
>        # Backwards compatibility: if derivationArgs contains passAsFile,
>        # we can't force structuredAttrs here yet.
>        __structuredAttrs = !(derivationArgs ? passAsFile);
> +      workspaces = lib.optionals (npmRoot != null) (package.workspaces or [ ]);

Style nit: Inherit used `lib` functions into the local scope.
