From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-desktop: init at 26.07
Date: Tue, 28 Jul 2026 16:42:46 +0000
Message-ID: <543940.rc3667492790@nixpkgs.nixlore.dev>
In-Reply-To: <543940.rc3665415252@nixpkgs.nixlore.dev>
References: <543940@nixpkgs.nixlore.dev> <543940.rc3665415252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543940#discussion_r3667492790
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    description = "${gomuks-web.meta.description} (Electron frontend)";
> +    mainProgram = "gomuks-desktop";
> +    inherit (gomuks-web.meta) license;
> +    maintainers = with lib.maintainers; [
> +      logn
> +      xaltsc
> +    ];
> +    platforms = lib.platforms.linux;

In that case, maybe you could mark upstream darwin support? I see they have windows as well.

```suggestion
    platforms = with lib.platforms; linux ++ darwin ++ windows;
    broken = stdenv.hostPlatform.isDarwin;
```
