From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figtree: init at 2.0.3
Date: Wed, 24 Dec 2025 18:38:54 +0000
Message-ID: <473902.rc2646148147@nixpkgs.nixlore.dev>
In-Reply-To: <473902.patch.6c40295729e8@nixpkgs.nixlore.dev>
References: <473902@nixpkgs.nixlore.dev> <473902.patch.6c40295729e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473902#discussion_r2646148147
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figtree/package.nix b/pkgs/by-name/fi/figtree/package.nix

```suggestion
  installPhase = ''
    runHook preInstall
  
    find $src/${finalAttrs.sourceRoot} -type f -iname '*.ttf' | while read f; do
      d="$out/share/fonts/truetype/figtree/$(basename "$f")"
      install -Dm644 -D "$f" "$d"
    done
    find $src/${finalAttrs.sourceRoot} -type f -iname '*.otf' | while read f; do
      d="$out/share/fonts/opentype/figtree/$(basename "$f")"
      install -Dm644 -D "$f" "$d"
    done
    
    runHook postInstall
  '';
```
