From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kontainer: init at 1.3.0
Date: Sun, 08 Feb 2026 06:22:12 +0000
Message-ID: <478383.rc2778661806@nixpkgs.nixlore.dev>
In-Reply-To: <478383.patch.9211fc85e2a2@nixpkgs.nixlore.dev>
References: <478383@nixpkgs.nixlore.dev> <478383.patch.9211fc85e2a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478383#discussion_r2778661806
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kontainer/package.nix b/pkgs/by-name/ko/kontainer/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      --replace-fail "ecm_find_qmlmodule(org.kde.kirigami REQUIRED)" "ecm_find_qmlmodule(org.kde.kirigami)"
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    kdePackages.extra-cmake-modules
> +    qt6.wrapQtAppsHook

```suggestion
    kdePackages.wrapQtAppsHook
```
Since this uses the KDE frameworks, it's best to use the build hooks consistently.
