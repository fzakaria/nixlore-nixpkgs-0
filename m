From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-system-tools: init at 1.4.0
Date: Sat, 11 Oct 2025 02:39:24 +0000
Message-ID: <444748.rc2422392288@nixpkgs.nixlore.dev>
In-Reply-To: <444748.patch.751be5e78052@nixpkgs.nixlore.dev>
References: <444748@nixpkgs.nixlore.dev> <444748.patch.751be5e78052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444748#discussion_r2422392288
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    wrapProgram "$out/bin/tt-oops" \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          tt-smi
> +          pstree
> +        ]
> +      }
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    install -Dm755 tt-oops/tt-oops.sh $out/bin/tt-oops
    wrapProgram "$out/bin/tt-oops" \
      --prefix PATH : ${
        lib.makeBinPath [
          tt-smi
          pstree
        ]
      }
    
    runHook postInstall
  '';
```
