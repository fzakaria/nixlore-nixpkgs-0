From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate12: add build options, add mrtnvgr to maintainers
Date: Mon, 10 Nov 2025 07:24:56 +0000
Message-ID: <460260.rc2509061773@nixpkgs.nixlore.dev>
In-Reply-To: <460260.patch.a6aeea504d55@nixpkgs.nixlore.dev>
References: <460260@nixpkgs.nixlore.dev> <460260.patch.a6aeea504d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460260#discussion_r2509061773
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    cp -r GATE12_artefacts/Release/LV2/GATE-12.lv2 $out/lib/lv2
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };

it's GitHub, nix-update can deal with it
```suggestion
  passthru.updateScript = nix-update-script { };
```
