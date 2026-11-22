From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: remove unexpected test binary
Date: Sun, 22 Nov 2026 21:39:09 +0000
Message-ID: <591833.rc4660143933@nixpkgs.nixlore.dev>
In-Reply-To: <591833.rc4660079639@nixpkgs.nixlore.dev>
References: <591833@nixpkgs.nixlore.dev> <591833.rc4660079639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591833#discussion_r4660143933
X-GitHub-Login: me-and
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

I don't understand what you mean by "skipping checks during a build will lead to a failure due to the missing file."  I've already verified the build succeeds with this change, and `fixupPhase` runs after `checkPhase` anyway.

That said, this did point out to me that I should have set `preFixup` rather than `fixupPhase`, as otherwise this PR overriding the normal `fixupPhase`.
