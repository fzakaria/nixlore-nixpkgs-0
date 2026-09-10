From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: install babashka.cli shell completions on supported versions
Date: Thu, 10 Sep 2026 09:17:53 +0000
Message-ID: <553908.rc3977499719@nixpkgs.nixlore.dev>
In-Reply-To: <553908.rc3817028088@nixpkgs.nixlore.dev>
References: <553908@nixpkgs.nixlore.dev> <553908.rc3817028088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553908#discussion_r3977499719
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babashka-unwrapped/package.nix b/pkgs/by-name/ba/babashka-unwrapped/package.nix
> @@ -39,11 +40,22 @@ buildGraalvmNativeImage (finalAttrs: {
> [...]
>  
> -  postInstall = ''
> -    installShellCompletion --cmd bb --bash ${./completions/bb.bash}
> -    installShellCompletion --cmd bb --zsh ${./completions/bb.zsh}
> -    installShellCompletion --cmd bb --fish ${./completions/bb.fish}
> -  '';
> +  postInstall =
> +    if lib.versionAtLeast finalAttrs.version "1.13.219" then

I agree with @SandaruKasa,  I think we should remove the `if` check. I generally try to avoid breaking workflows for users, but this approach overcomplicates the expression for a edge case and adds maintenance overhead for little gain.

If a user needs an older version, they are already overriding the derivation and can override `postInstall` as well. A comment explaining this should be enough, and we can remove the static completion files

Other than that, LGTM.
