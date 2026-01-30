From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Fri, 30 Jan 2026 08:52:04 +0000
Message-ID: <458083.rc2745259568@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2745259568
X-GitHub-Login: doronbehar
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

I checked out the output of:

```
nix-locate share/templates
```

And found only `tuxguitar` is putting files in such a directory. This is completely not an FHS standard. Are you sure that if you'd keep them in `$out/lib/tuxguitar/share/templates` you will not see any templates in the GUI?
