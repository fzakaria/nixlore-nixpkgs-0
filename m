From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Sat, 09 Aug 2025 16:34:45 +0000
Message-ID: <432183.rc2264848047@nixpkgs.nixlore.dev>
In-Reply-To: <432183.r3103135100@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.r3103135100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2264848047
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-epic-integration/package.nix b/pkgs/by-name/he/heroic-epic-integration/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      This is a Windows executable that pretends to be EpicGamesLauncher.exe for
> +      games that expect it to be their parent process.
> +    '';
> +    homepage = "https://github.com/Etaash-mathamsetty/heroic-epic-integration";
> +    changelog = "https://github.com/Etaash-mathamsetty/heroic-epic-integration/releases/tag/v${finalAttrs.version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aidalgol ];
> +  };

```suggestion
  meta = {
    description = "Wrapper process for games launched through Heroic Games Launcher";
    longDescription = ''
      This is a Windows executable that pretends to be EpicGamesLauncher.exe for
      games that expect it to be their parent process.
    '';
    homepage = "https://github.com/Etaash-mathamsetty/heroic-epic-integration";
    changelog = "https://github.com/Etaash-mathamsetty/heroic-epic-integration/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ aidalgol ];
  };
```
