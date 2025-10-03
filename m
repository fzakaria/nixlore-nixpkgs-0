From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown-or-switch: init at 1.1.3
Date: Fri, 03 Oct 2025 15:52:17 +0000
Message-ID: <447227.rc2402450098@nixpkgs.nixlore.dev>
In-Reply-To: <447227@nixpkgs.nixlore.dev>
References: <447227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447227#discussion_r2402450098
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shutdown_or_switch/package.nix b/pkgs/by-name/sh/shutdown_or_switch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "master";
> +    sha256 = "sha256-NbZyQu23gr0O1QHbhLbcaTXV6t639akW9PF0Jq4Sc3Y=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/plasma/plasmoids/
> +    cp -r $src/package $out/share/plasma/plasmoids/org.kde.plasma.shutdownorswitch
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/plasma/plasmoids/
    cp -r $src/package $out/share/plasma/plasmoids/org.kde.plasma.shutdownorswitch
    
    runHook postInstall
  '';
```
