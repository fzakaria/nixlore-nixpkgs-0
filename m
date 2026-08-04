From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-app: init at 1.1.2
Date: Tue, 04 Aug 2026 07:30:05 +0000
Message-ID: <547419.rc3710333944@nixpkgs.nixlore.dev>
In-Reply-To: <547419.rc3710290102@nixpkgs.nixlore.dev>
References: <547419@nixpkgs.nixlore.dev> <547419.rc3710290102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547419#discussion_r3710333944
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    extraInstallCommands =
> +      let
> +        contents = appimageTools.extractType2 { inherit pname src version; };
> +      in
> +      ''
> +        install -Dm444 "${contents}/usr/share/applications/GitHub Copilot.desktop" $out/share/applications/github-copilot-app.desktop
> +        substituteInPlace $out/share/applications/github-copilot-app.desktop \
> +          --replace-fail "Exec=github %u" "Exec=github-copilot-app %u"

Thanks for the review, @codgician! I will fix the icon soon. 🙇
