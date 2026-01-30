From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 10:19:20 +0000
Message-ID: <458083.rc2745578451@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2745259568@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2745259568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2745578451
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,237 @@
> [...]
> +      fi
> +    done
> +
> +    # Only install templates that should appear in "Create New" menu (not localized defaults) - workaround for https://github.com/helge17/tuxguitar/issues/961
> +    mkdir -p $out/share/templates
> +    cp $out/lib/tuxguitar/share/templates/template-1.tg $out/share/templates/
> +    cp $out/lib/tuxguitar/share/templates/template-2.tg $out/share/templates/
> +    cp $out/lib/tuxguitar/share/templates/templates.xml $out/share/templates/

```
❯ nix build nixpkgs#kdePackages.calligra
❯ ls result/share/templates                                                      
Illustration.desktop  Presentation.desktop  SpreadSheet.desktop  TextDocument.desktop
```

It might be rare but seems standard
