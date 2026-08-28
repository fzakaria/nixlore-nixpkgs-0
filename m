From: "jetcookies" <jetcookies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canoe: init at 0.5.1
Date: Fri, 28 Aug 2026 15:36:32 +0000
Message-ID: <540094.rc3881890721@nixpkgs.nixlore.dev>
In-Reply-To: <540094.patch.5d9cc333bd88@nixpkgs.nixlore.dev>
References: <540094@nixpkgs.nixlore.dev> <540094.patch.5d9cc333bd88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540094#discussion_r3881890721
X-GitHub-Login: jetcookies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canoe/package.nix b/pkgs/by-name/ca/canoe/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +        comment = finalAttrs.meta.description;
> +        exec = "${lib.getExe river} -c ${finalAttrs.meta.mainProgram}";
> +      };
> +    in
> +    ''
> +      install -Dm644 ${desktopItem}/share/applications/canoe.desktop -t $out/share/wayland-sessions/
> +    '';
> +

[services.displayManager.sessionPackages](https://github.com/NixOS/nixpkgs/blob/589a35425013194dc27740a47002b883bece9437/nixos/modules/services/display-managers/default.nix#L26)
```suggestion
  passthru.providedSessions = [ "canoe" ];
```
