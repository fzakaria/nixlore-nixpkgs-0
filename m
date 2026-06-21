From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper-engine: init at 3.0.0
Date: Sun, 21 Jun 2026 22:28:59 +0000
Message-ID: <527401.rc3449155281@nixpkgs.nixlore.dev>
In-Reply-To: <527401.rc3408578208@nixpkgs.nixlore.dev>
References: <527401@nixpkgs.nixlore.dev> <527401.rc3408578208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527401#discussion_r3449155281
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/waypaper-engine \
> +      --add-flags $out/libexec/waypaper-engine/apps/desktop/dist-electron/main.js
> +
> +    makeWrapper ${finalAttrs.passthru.backend}/bin/daemon $out/bin/waypaper-daemon \

Do you want something like this?

```nix

    cp ${finalAttrs.passthru.backend}/bin/daemon $out/bin/daemon
    makeWrapper $out/bin/daemon $out/bin/waypaper-daemon \
      --prefix PATH : ${
        lib.makeBinPath [
          awww
          feh
        ]
      }
```
