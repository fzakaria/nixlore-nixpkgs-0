From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow5: init at 7.55
Date: Wed, 22 Jul 2026 10:07:23 +0000
Message-ID: <504152.rc3629344087@nixpkgs.nixlore.dev>
In-Reply-To: <504152.patch.3b929e2577c7@nixpkgs.nixlore.dev>
References: <504152@nixpkgs.nixlore.dev> <504152.patch.3b929e2577c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504152#discussion_r3629344087
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow5/package.nix b/pkgs/by-name/fl/flow5/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      substituteInPlace "$f" \
> +        --replace-fail "PREFIX = /usr/local" "PREFIX = $out"
> +    done
> +
> +    substituteInPlace fl5-app/fl5-app.pro \
> +      --replace-fail 'desktop.path = $$(HOME)/.local/share/applications' "desktop.path = $out/share/applications"
> +  '';
> +

The .desktop file has broken entries for `Exec` and `Icon`:

```
Exec=/usr/local/bin/flow5
Icon=/usr/local/share/flow5/flow5.png
```

Could be fixed in `postInstall`
