From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix-apple: init at 3.13.0
Date: Tue, 17 Mar 2026 22:24:29 +0000
Message-ID: <500784.rc2949856830@nixpkgs.nixlore.dev>
In-Reply-To: <500784.patch.dc943556f246@nixpkgs.nixlore.dev>
References: <500784@nixpkgs.nixlore.dev> <500784.patch.dc943556f246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500784#discussion_r2949856830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwix-apple/package.nix b/pkgs/by-name/ki/kiwix-apple/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    description = "Offline reader for Web content";
> +    mainProgram = "kiwix";
> +    platforms = lib.platforms.darwin;
> +    homepage = "https://get.kiwix.org/en/solutions/applications/";
> +    downloadPage = "https://get.kiwix.org/en/solutions/applications/kiwix-reader/";
> +    changelog = "https://github.com/kiwix/kiwix-apple/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ MysteryBlokHed ];

```suggestion
    changelog = "https://github.com/kiwix/kiwix-apple/blob/${finalAttrs.version}/CHANGELOG.md";
    description = "Offline reader for Web content";
    downloadPage = "https://get.kiwix.org/en/solutions/applications/kiwix-reader";
    homepage = "https://get.kiwix.org/en/solutions/applications";
    license = lib.licenses.gpl3Plus;
    mainProgram = "kiwix";
    maintainers = with lib.maintainers; [ MysteryBlokHed ];
    platforms = lib.platforms.darwin;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```

Fix changelog link and add `sourceProvenance`.
