From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pytango,zapf,quango,pluto}: init
Date: Mon, 03 Aug 2026 11:20:32 +0000
Message-ID: <547650.rc3703430004@nixpkgs.nixlore.dev>
In-Reply-To: <547650.patch.5e0f62d512fc@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev> <547650.patch.5e0f62d512fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650#discussion_r3703430004
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pluto/default.nix b/pkgs/development/python-modules/pluto/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  # `qt.qpa.plugin: Could not find the Qt platform plugin` and a crash.
> +  nativeBuildInputs = [
> +    qt5.wrapQtAppsHook
> +  ];
> +
> +  dontWrapQtApps = true;
> +  preFixup = ''
> +    wrapQtApp "$out/bin/pluto"

What is the purpose of disabling the wrap hook when later wrapping the application manually?
