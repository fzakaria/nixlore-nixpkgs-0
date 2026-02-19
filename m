From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] schildi-revenge: Init at 2026.01.26
Date: Thu, 19 Feb 2026 13:03:08 +0000
Message-ID: <485350.rc2827762431@nixpkgs.nixlore.dev>
In-Reply-To: <485350.patch.9d0dc703df22@nixpkgs.nixlore.dev>
References: <485350@nixpkgs.nixlore.dev> <485350.patch.9d0dc703df22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485350#discussion_r2827762431
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schildi-revenge/package.nix b/pkgs/by-name/sc/schildi-revenge/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  postFixup = ''
> +    patchelf $out/lib/app/libskiko-linux-x64.so \
> +    --add-rpath ${lib.makeLibraryPath [ libGL ]}
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

```suggestion
  meta = {
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryBytecode # mitm cache
  ];
```

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gradle.section.md
