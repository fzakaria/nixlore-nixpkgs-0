From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] still: init at 0.0.9
Date: Sun, 10 May 2026 05:27:12 +0000
Message-ID: <518410.rc3214362092@nixpkgs.nixlore.dev>
In-Reply-To: <518410.patch.8407ffe708bf@nixpkgs.nixlore.dev>
References: <518410@nixpkgs.nixlore.dev> <518410.patch.8407ffe708bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518410#discussion_r3214362092
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/still/package.nix b/pkgs/by-name/st/still/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = {
> +    description = "Freeze the screen of a Wayland compositor until a provided command exits";
> +    homepage = "https://github.com/faergeek/still";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.fazzi ];
> +  };

```suggestion
  meta = {
    description = "Freeze the screen of a Wayland compositor until a provided command exits";
    homepage = "https://github.com/faergeek/still";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "still";
    maintainers = [ lib.maintainers.fazzi ];
  };
```
consider adding a `mainProgram` - this will allow getting the binary with `lib.getExe` and running it via `nix run nixpkgs#still`
