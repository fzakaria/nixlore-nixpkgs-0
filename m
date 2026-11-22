From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: remove unexpected test binary
Date: Sun, 22 Nov 2026 23:28:23 +0000
Message-ID: <591833.rc4660551868@nixpkgs.nixlore.dev>
In-Reply-To: <591833.rc4660079639@nixpkgs.nixlore.dev>
References: <591833@nixpkgs.nixlore.dev> <591833.rc4660079639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591833#discussion_r4660551868
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
> @@ -42,6 +42,14 @@ buildGoModule (finalAttrs: {
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
>  
> +  # By default, a "test" binary is installed in the bin directory.  That
> +  # doesn't seem to be useful for end users, and can conflict with the "test"
> +  # binary that some applications expect to find on the PATH as provided by
> +  # coreutils or similar.
> +  fixupPhase = ''

Thanks for checking.

And I should have been more clear: by "skipping checks" I meant running certain phases manually for debugging purposes, via `nix develop` for instance. I do that locally when the CI fails for non-obvious reasons, like it did on a recent update of this package. In that scenario, `fixupPhase` now fails after this commit if the person troubleshooting didn't run `checkPhase` (because `bin/` doesn't have the test binary).
Just a QoL suggestion. It doesn't change the outcome of a nixpkgs build.
