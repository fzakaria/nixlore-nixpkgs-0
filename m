From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetring: init at 0.32; debian-archive-keyring: init at 2025.1
Date: Mon, 29 Jun 2026 19:58:21 +0000
Message-ID: <536708.rc3494370335@nixpkgs.nixlore.dev>
In-Reply-To: <536708.patch.40a1358515ee@nixpkgs.nixlore.dev>
References: <536708@nixpkgs.nixlore.dev> <536708.patch.40a1358515ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536708#discussion_r3494370335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetring/package.nix b/pkgs/by-name/je/jetring/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    installBin jetring-{accept,apply,build,diff,explode,gen,review,signindex,checksum}
> +
> +    for f in $out/bin/*; do
> +      wrapProgram "$f" --prefix PATH : ${lib.getBin gnupg}/bin

```suggestion
      wrapProgram "$f" --prefix PATH : ${lib.makeBinPath [ gnupg ]}
```
