From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 14:25:21 +0000
Message-ID: <480103.rc2698714891@nixpkgs.nixlore.dev>
In-Reply-To: <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2698714891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  postFixup = ''
> +    # Patch desktop entry for downstream compatibility
> +    substituteInPlace $out/share/applications/${finalAttrs.appname}.desktop \
> +      --replace-fail "Exec=/opt/${finalAttrs.appname}/bin/${finalAttrs.appname}.sh" "Exec=${finalAttrs.pname}"
> +
> +    # Patch launcher to support prepending LD_LIBRARY_PATH
> +    substituteInPlace $out/opt/${finalAttrs.appname}/bin/${finalAttrs.appname}.sh \

```suggestion
    substituteInPlace $out/share/applications/PixInsight.desktop \
      --replace-fail "Exec=/opt/PixInsight/bin/PixInsight.sh" "Exec=PixInsight"

    # Patch launcher to support prepending LD_LIBRARY_PATH
    substituteInPlace $out/opt/PixInsight/bin/PixInsight.sh \
```
