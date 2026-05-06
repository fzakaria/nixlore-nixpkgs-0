From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Wed, 06 May 2026 23:33:44 +0000
Message-ID: <507477.rc3198129073@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3198129073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +      cp usr/polkit-1/actions/com.windscribe.authhelper.policy $out/share/polkit-1/actions/
> +      sed -i "s|/opt/windscribe|$out/opt/windscribe|g" \
> +        $out/share/polkit-1/actions/com.windscribe.authhelper.policy
> +
> +      # Desktop entry and icons
> +      mkdir -p $out/share/applications
> +      cp usr/share/applications/windscribe.desktop $out/share/applications/
> +      sed -i "s|/opt/windscribe/Windscribe|windscribe|g" \

Please replace all literal string replaces with substituteInPlace FILE --replace-fail FROM TO, so that we notice when the strings no longer match.
