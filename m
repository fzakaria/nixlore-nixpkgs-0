From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 11:30:43 +0000
Message-ID: <487595.rc2773687647@nixpkgs.nixlore.dev>
In-Reply-To: <487595.r3762539204@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev> <487595.r3762539204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#discussion_r2773687647
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linphone-bin/package.nix b/pkgs/by-name/li/linphone-bin/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  extraInstallCommands =
> +    let
> +      appimageContents = appimageTools.extract { inherit pname version src; };
> +    in
> +    ''
> +      install -m 444 -D ${appimageContents}/usr/share/applications/linphone.desktop $out/share/applications/${pname}.desktop
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace-fail "Name=Linphone" "Name=Linphone (Nix)" \

Why the `(Nix)` part? Seems a bit odd considering we don't do that for other apps.

If the goal is to distinguish it from `linphone`, perhaps `Linphone (AppImage)` would be a better fit?
