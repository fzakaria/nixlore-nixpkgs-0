From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Mon, 10 Aug 2026 17:50:14 +0000
Message-ID: <443747.rc3751989707@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3751989707
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    substituteInPlace init/gophernicus.xinetd.in \
> +      --replace-fail ' -h@HOSTNAME@' '''
> +
> +    substituteInPlace init/gophernicus.env.in \
> +      --replace-fail '-h @HOSTNAME@ ' '''
> +
> +    substituteInPlace init/org.gophernicus.server.plist.in \
> +      --replace-fail '${"\t\t"}<string>-h@HOSTNAME@</string>${"\n"}' '''

```suggestion
      --replace-fail '${"\t\t"}<string>-h@HOSTNAME@</string>${"\n"}' ''' \
      --replace-fail '/usr/local/sbin' '${placeholder "out"}/sbin'
```
