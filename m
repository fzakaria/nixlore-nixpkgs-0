From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-app: init at 1.1.11
Date: Fri, 21 Aug 2026 20:27:10 +0000
Message-ID: <554431.rc3833467515@nixpkgs.nixlore.dev>
In-Reply-To: <554431.patch.b362b947e57c@nixpkgs.nixlore.dev>
References: <554431@nixpkgs.nixlore.dev> <554431.patch.b362b947e57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554431#discussion_r3833467515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +        cp usr/bin/git-credential-copilot $out/bin/
> +
> +        # Update desktop file to use the new executable name
> +        substituteInPlace $out/share/applications/*.desktop \
> +          --replace-fail "Exec=github" "Exec=github-copilot-app"
> +
> +        runHook postInstall
> +      '';

```suggestion
  installPhase =
  ''
    runHook preInstall
  ''
  + (if stdenv.hostPlatform.isDarwin then
      ''
        mkdir -p $out/Applications
        cp -r *.app $out/Applications/

        mkdir -p $out/bin
        ln -s "$out/Applications/"*.app/Contents/MacOS/* $out/bin/github-copilot-app
      ''
    else
      ''
        mkdir -p $out/bin $out/share $out/lib

        cp -r usr/share/* $out/share/
        cp -r usr/lib/* $out/lib/

        # Rename the main executable from github to github-copilot-app to avoid conflicts
        mv usr/bin/github $out/bin/github-copilot-app
        cp usr/bin/git-credential-copilot $out/bin/

        # Update desktop file to use the new executable name
        substituteInPlace $out/share/applications/*.desktop \
          --replace-fail "Exec=github" "Exec=github-copilot-app"
      '')
    + ''
      runHook postInstall
    '';
```
