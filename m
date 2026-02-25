From: "egorkonovalov" <egorkonovalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: add missing deps to buildInputs
Date: Wed, 25 Feb 2026 13:20:31 +0000
Message-ID: <493604.rc2853018391@nixpkgs.nixlore.dev>
In-Reply-To: <493604.patch.f0d576a127e7@nixpkgs.nixlore.dev>
References: <493604@nixpkgs.nixlore.dev> <493604.patch.f0d576a127e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493604#discussion_r2853018391
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -153,6 +153,8 @@ python3Packages.buildPythonApplication rec {
>    buildInputs = [
>      qt6.qtbase
>      qt6.qtsvg
> +    qt6.qtwebchannel

`qt6.qtwebengine` has `qt6.qtwebchannel` in [`propagatedBuildInputs`](https://github.com/NixOS/nixpkgs/blob/bc00e2eac2c9b5038a630118a9ba9f36d866eeb0/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix#L206C5-L206C17), so there's no need to include it here.
