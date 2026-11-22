From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: remove unexpected test binary
Date: Sun, 22 Nov 2026 21:58:07 +0000
Message-ID: <591833.rc4660220479@nixpkgs.nixlore.dev>
In-Reply-To: <591833.rc4660079639@nixpkgs.nixlore.dev>
References: <591833@nixpkgs.nixlore.dev> <591833.rc4660079639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591833#discussion_r4660220479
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

The file is added in the `installPhase` by https://github.com/NixOS/nixpkgs/blob/93a9ed0a866099a230ed5146a5bb7d16fd5c9b14/pkgs/build-support/go/module.nix#L385-L394, which just copies everything from `$GOPATH/bin` into `$out/bin`.
