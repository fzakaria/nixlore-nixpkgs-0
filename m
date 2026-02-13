From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] middledrag: init at 1.4.2.4
Date: Fri, 13 Feb 2026 15:03:56 +0000
Message-ID: <477963.rc2804666769@nixpkgs.nixlore.dev>
In-Reply-To: <477963.patch.520deefe169c@nixpkgs.nixlore.dev>
References: <477963@nixpkgs.nixlore.dev> <477963.patch.520deefe169c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477963#discussion_r2804666769
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/middledrag/package.nix b/pkgs/by-name/mi/middledrag/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    platforms = [
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +    maintainers = with maintainers; [ nullpointerdepressivedisorder ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "MiddleDrag";
> +  };

```suggestion
  meta = {
    description = "Three-finger click and drag simulation for macOS trackpads";
    homepage = "https://middledrag.app";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ nullpointerdepressivedisorder ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    mainProgram = "MiddleDrag";
    platforms = lib.platforms.darwin;
  };
```

The preference is with lib is not meant to be used like `meta = with lib;` instead you use it for each meta like `maintainer`, `sourceProvenance`, `licences` & platforms` for more info please see https://github.com/NixOS/nixpkgs/issues/371862. And the meta is preferred to be formatted like in the meta chapter in stdenv to keep consistency of reading meta, but not necessarily required just a personal choice.
