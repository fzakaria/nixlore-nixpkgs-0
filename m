From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asphalt: init at 2.0.2
Date: Sat, 04 Apr 2026 05:23:54 +0000
Message-ID: <506404.rc3035160627@nixpkgs.nixlore.dev>
In-Reply-To: <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
References: <506404@nixpkgs.nixlore.dev> <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404#discussion_r3035160627
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asphalt/package.nix b/pkgs/by-name/as/asphalt/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    description = "An assets-as-files tool for Roblox";
> +    homepage = "https://github.com/jackTabsCode/asphalt";
> +    changelog = "https://github.com/jackTabsCode/asphalt/releases/tag/v${finalAttrs.version}";
> +    downloadPage = "https://github.com/jackTabsCode/asphalt/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "asphalt";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ mudmaster556 ];

```suggestion

  passthru.updateScript = nix-update-script { };

  meta = {
    changelog = "https://github.com/jackTabsCode/asphalt/releases/tag/${finalAttrs.src.tag}";
    description = "Assets-as-files tool for Roblox";
    longDescription = ''
      Asphalt is a command line tool used to upload assets to Roblox
      and easily reference them in code.  It's a modern alternative to
      [Tarmac](https://github.com/Roblox/Tarmac).
    '';
    homepage = "https://github.com/jackTabsCode/asphalt";
    license = lib.licenses.mit;
    mainProgram = "asphalt";
    maintainers = with lib.maintainers; [ mudmaster556 ];
```
