From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fork: init at 2.57.1
Date: Wed, 08 Oct 2025 23:32:31 +0000
Message-ID: <449687.rc2415234107@nixpkgs.nixlore.dev>
In-Reply-To: <449687.patch.d3bf47068738@nixpkgs.nixlore.dev>
References: <449687@nixpkgs.nixlore.dev> <449687.patch.d3bf47068738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449687#discussion_r2415234107
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-fork/package.nix b/pkgs/by-name/gi/git-fork/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      description = "Git client";
> +      homepage = "https://git-fork.com";
> +      license = licenses.unfree;
> +      maintainers = with maintainers; [ dudeofawesome ];
> +      platforms = platforms.darwin;
> +      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +      mainProgram = "fork";
> +    };

Good idea but we don't have to do all that.
```suggestion
  meta = {
      description = "Git client";
      homepage = "https://git-fork.com";
      license = lib.licenses.unfree;
      maintainers = with lib.maintainers; [ dudeofawesome ];
      platforms = lib.platforms.darwin;
      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
      mainProgram = "fork";
    };
```
