From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: install babashka.cli shell completions on supported versions
Date: Thu, 20 Aug 2026 19:19:51 +0000
Message-ID: <553908.rc3824642497@nixpkgs.nixlore.dev>
In-Reply-To: <553908.rc3817028088@nixpkgs.nixlore.dev>
References: <553908@nixpkgs.nixlore.dev> <553908.rc3817028088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553908#discussion_r3824642497
X-GitHub-Login: Sohalt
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

Good point. I was thinking that it would allow overriding the version and still have the derivation work. But you can also just use an old version of nixpkgs if you need an older version of babashka.
