From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontc: init at 0.3.0, googlesans-code: init at 6.000
Date: Sun, 03 Aug 2025 14:13:20 +0000
Message-ID: <430178.rc2249994468@nixpkgs.nixlore.dev>
In-Reply-To: <430178.patch.d8c4d45f7fa0@nixpkgs.nixlore.dev>
References: <430178@nixpkgs.nixlore.dev> <430178.patch.d8c4d45f7fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430178#discussion_r2249994468
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/googlesans-code/package.nix b/pkgs/by-name/go/googlesans-code/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    fontc
> +  ];
> +
> +  buildPhase = ''
> +    mkdir -p fonts/variable
> +    fontc sources/GoogleSansCode.glyphspackage --flatten-components --decompose-transformed-components --output-file "fonts/variable/GoogleSansCode[wght].ttf"
> +    fontc sources/GoogleSansCode-Italic.glyphspackage --flatten-components --decompose-transformed-components --output-file "fonts/variable/GoogleSansCode-Italic[wght].ttf"
> +  '';

add hooks

```suggestion
  buildPhase = ''
    runHook preBuild

    mkdir -p fonts/variable
    fontc sources/GoogleSansCode.glyphspackage --flatten-components --decompose-transformed-components --output-file "fonts/variable/GoogleSansCode[wght].ttf"
    fontc sources/GoogleSansCode-Italic.glyphspackage --flatten-components --decompose-transformed-components --output-file "fonts/variable/GoogleSansCode-Italic[wght].ttf"

    runHook postBuild
  '';
```
