From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-app: init at 1.1.2
Date: Tue, 04 Aug 2026 07:23:18 +0000
Message-ID: <547419.rc3710290102@nixpkgs.nixlore.dev>
In-Reply-To: <547419.patch.756f616a2561@nixpkgs.nixlore.dev>
References: <547419@nixpkgs.nixlore.dev> <547419.patch.756f616a2561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547419#discussion_r3710290102
X-GitHub-Login: codgician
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

The desktop entry still references `Icon=github`, but the icon is installed as `github-copilot-app.png`. Please either update the desktop entry accordingly:   

```
substituteInPlace $out/share/applications/github-copilot-app.desktop \
  --replace-fail "Exec=github %u" "Exec=github-copilot-app %u" \
  --replace-fail "Icon=github" "Icon=github-copilot-app"                                                        
```

Or keep the installed icon name as `github.png`.
