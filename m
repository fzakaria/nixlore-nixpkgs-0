From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Wed, 06 May 2026 23:34:00 +0000
Message-ID: <507477.rc3198129862@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3198129862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +      cp usr/share/applications/windscribe.desktop $out/share/applications/
> +      sed -i "s|/opt/windscribe/Windscribe|windscribe|g" \
> +        $out/share/applications/windscribe.desktop
> +      cp -r usr/share/icons $out/share/
> +
> +      # Autostart entry (app checks /etc/windscribe/autostart/ for "Launch on Startup")
> +      mkdir -p $out/etc/xdg/autostart
> +      if [ -f etc/windscribe/autostart/windscribe.desktop ]; then

```suggestion
```
or use proper nix conditions and do not silently skip the install
