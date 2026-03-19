From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: fix build by preserving original filename
Date: Thu, 19 Mar 2026 07:40:39 +0000
Message-ID: <501183.rc2958355417@nixpkgs.nixlore.dev>
In-Reply-To: <501183.patch.065a08ad12ff@nixpkgs.nixlore.dev>
References: <501183@nixpkgs.nixlore.dev> <501183.patch.065a08ad12ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501183#discussion_r2958355417
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
> @@ -32,12 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    install -Dm755 copilot $out/libexec/copilot
>      runHook postInstall
>    '';
>  
>    postInstall = ''
> -    wrapProgram $out/bin/copilot \
> +    # Filename must explictly be "copilot" for internal self-referencing
> +    makeBinaryWrapper $out/libexec/copilot $out/bin/copilot \

```suggestion
    makeWrapper $out/libexec/copilot $out/bin/copilot \
```

There's no need to repeat `makeBinaryWrapper` here, you can directly use `makeWrapper` here since `makeBinaryWrapper` is passed in the parameters.
