From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pytango,zapf,quango,pluto}: init
Date: Mon, 03 Aug 2026 11:21:48 +0000
Message-ID: <547650.rc3703437009@nixpkgs.nixlore.dev>
In-Reply-To: <547650.patch.671ec350af06@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev> <547650.patch.671ec350af06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650#discussion_r3703437009
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quango/default.nix b/pkgs/development/python-modules/quango/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  nativeBuildInputs = [
> +    qt5.wrapQtAppsHook
> +  ];
> +
> +  dontWrapQtApps = true;
> +  preFixup = ''
> +    wrapQtApp "$out/bin/quango"
> +  '';

Same thing here with disabled wrapping. Also could we wrap quango-mlzgui here as well? It also creates a QApplication, but currently aborts because it cannot find the Qt platform plugins
