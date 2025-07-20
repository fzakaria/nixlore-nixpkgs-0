From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add jalbum 37.7
Date: Sun, 20 Jul 2025 12:25:25 +0000
Message-ID: <426724.rc2217789755@nixpkgs.nixlore.dev>
In-Reply-To: <426724.patch.dfbb69571204@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev> <426724.patch.dfbb69571204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724#discussion_r2217789755
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jalbum/package.nix b/pkgs/by-name/ja/jalbum/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      common-updater-scripts
> +      gnused
> +    ];
> +    text = ''
> +      LATEST_VERSION=$(curl -Lsf https://jalbum.net/en/downloadmirror | sed -n 's!^.*<h1>Download jAlbum \(.*\)</h1>!\1!p')
> +      update-source-version jalbum "$LATEST_VERSION"
> +    '';
> +  });

```suggestion
  passthru.updateScript = lib.getExe (writeShellApplication {
    name = "update-jalbum";
    runtimeInputs = [
      curl
      common-updater-scripts
      gnused
    ];
    text = ''
      LATEST_VERSION=$(curl -Lsf https://jalbum.net/en/downloadmirror | sed -n 's!^.*<h1>Download jAlbum \(.*\)</h1>!\1!p')
      update-source-version jalbum "$LATEST_VERSION"
    '';
  });

  meta = {
    description = "Free Photo Gallery Software for Any Website";
    homepage = "https://jalbum.net";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ silmaril ];
    mainProgram = "jalbum";
    platforms = lib.platforms.unix;
    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
  };
```
