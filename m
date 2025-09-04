From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: disable vulnerable Qt5 webengine by default, add Qt6 support, clean, adopt
Date: Thu, 04 Sep 2025 11:57:48 +0000
Message-ID: <437521.rc2321825873@nixpkgs.nixlore.dev>
In-Reply-To: <437521.patch.fb015a02d6ca@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev> <437521.patch.fb015a02d6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521#discussion_r2321825873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
> @@ -45,22 +93,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "PythonQt is a dynamic Python binding for the Qt framework. It offers an easy way to embed the Python scripting language into your C++ Qt applications";
> -    homepage = "https://pythonqt.sourceforge.net/";
> +    homepage = "https://mevislab.github.io/pythonqt/";
>      license = licenses.lgpl21;
>      platforms = platforms.all;
>      maintainers = with maintainers; [ hlolli ];
> +    # ref. https://github.com/MeVisLab/pythonqt/issues/276
> +    broken = (stdenv.hostPlatform.isDarwin && qt6Support);

```suggestion
    broken = stdenv.hostPlatform.isDarwin && qt6Support;
```
