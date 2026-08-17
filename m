From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 17 Aug 2026 17:20:44 +0000
Message-ID: <552262.rc3797491913@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3797262409@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3797262409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3797491913
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +
> +      mkdir -p $out
> +      find . -type d -name node_modules -exec cp -R --parents {} $out \;
> +
> +      runHook postInstall
> +    '';
> +
> +    dontFixup = true;

```suggestion
    # Prevents breaking symlinks in node_modules
    dontFixup = true;
```
