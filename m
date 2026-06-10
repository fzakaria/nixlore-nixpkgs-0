From: "yunusey" <yunusey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Wed, 10 Jun 2026 02:23:43 +0000
Message-ID: <530138.rc3385069040@nixpkgs.nixlore.dev>
In-Reply-To: <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3385069040
X-GitHub-Login: yunusey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 release/proton-drive $out/bin/proton-drive
> +    wrapProgram $out/bin/proton-drive \
> +      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}

I think we should avoid unsafe secrets altogether, as mentioned earlier, and link the libraries instead:

```suggestion
    install -Dm755 release/proton-drive $out/bin/proton-drive
    wrapProgram $out/bin/proton-drive \
      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath secretsLibs}" \
      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
```

And if you want to stick to the use of unsafe secrets (I don't think it is a good idea), you should wrap it directly:

```suggestion
    install -Dm755 release/proton-drive $out/bin/proton-drive
    wrapProgram $out/bin/proton-drive \
      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
      --set PROTON_DRIVE_UNSAFE_SECRETS yes
```
