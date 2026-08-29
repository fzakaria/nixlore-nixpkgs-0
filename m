From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Sat, 29 Aug 2026 21:24:12 +0000
Message-ID: <554366.rc3887717881@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3887717881
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -0,0 +1,95 @@
> [...]
> +    process.argv = [
> +      (lib.getExe cfg.package)
> +      "-config"
> +      configOutPath
> +    ];
> +
> +    configData."${configFile}".source = settingsFormat.generate configFile cfg.settings;
> +  }

See next comment.

```suggestion
     git-pages.settings.storage.fs.root = mkDefault "/var/lib/private/git-pages/data";
  }
```
