From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 13:30:02 +0000
Message-ID: <483099.rc2746297475@nixpkgs.nixlore.dev>
In-Reply-To: <483099.patch.fbbca38ddee3@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.patch.fbbca38ddee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2746297475
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -1,30 +1,328 @@
> [...]
> +
> +    # Add binary to bin/
> +    mkdir -p $out/bin/
> +    ln -s ../lib/zotero $out/bin/zotero
> +
> +    # Install icons
> +    for size in 32 64 128; do      install -Dm444 "app/linux/icons/icon''${size}.png" "$out/share/icons/hicolor/''${size}x''${size}/apps/zotero.png"
> +    done

```suggestion
    for size in 32 64 128; do
      install -Dm444 "app/linux/icons/icon''${size}.png" "$out/share/icons/hicolor/''${size}x''${size}/apps/zotero.png"
    done
```
