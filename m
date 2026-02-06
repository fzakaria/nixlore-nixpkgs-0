From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 11:28:53 +0000
Message-ID: <487595.rc2773680396@nixpkgs.nixlore.dev>
In-Reply-To: <487595.r3762539204@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev> <487595.r3762539204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#discussion_r2773680396
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linphone-bin/package.nix b/pkgs/by-name/li/linphone-bin/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    let
> +      appimageContents = appimageTools.extract { inherit pname version src; };
> +    in
> +    ''
> +      install -m 444 -D ${appimageContents}/usr/share/applications/linphone.desktop $out/share/applications/${pname}.desktop
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace-fail "Name=Linphone" "Name=Linphone (Nix)" \
> +        --replace-fail "Exec=linphone" "Exec=$out/bin/${pname}"

Using the full path in `Exec` can cause some issues in certain desktop environments, notably KDE where if you choose to override the shortcut (e.g. by adding environment variables, which then creates a duplicate in `~/.local/share/applications`) and then update the derivation, KDE picks it up as a separate application, leading to duplicate entries in the app menu.
