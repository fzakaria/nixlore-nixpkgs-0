From: "Rignchen" <Rignchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] worm-hole: init at 4.1.1
Date: Sun, 07 Jun 2026 13:43:05 +0000
Message-ID: <528166.rc3369443210@nixpkgs.nixlore.dev>
In-Reply-To: <528166.rc3367968280@nixpkgs.nixlore.dev>
References: <528166@nixpkgs.nixlore.dev> <528166.rc3367968280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528166#discussion_r3369443210
X-GitHub-Login: Rignchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worm-hole/package.nix b/pkgs/by-name/wo/worm-hole/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    description = "CLI tool to easily jump between directories";
> +    homepage = "https://gitlab.com/Rignchen/worm_hole";
> +    changelog = "https://gitlab.com/Rignchen/worm_hole/-/releases/v${finalAttrs.version}";
> +    maintainers = with lib.maintainers; [ rignchen ];
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +  };
> +  __structuredAttrs = true;

Hi, I don't remember seeing that in the conventions, did I miss it or is it not documented? in second case would it make sens to open an issue about it?

I moved it, not entirely sure I placed it where you suggested
```nix
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "worm-hole";
  version = "4.0.1";

  __structuredAttrs = true;

  src = fetchFromGitLab {};
```
