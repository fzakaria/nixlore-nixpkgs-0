From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] birdfont: fix build failure; birdfont,xmlbird: adopt, modernize, move to by-name
Date: Thu, 09 Apr 2026 23:12:51 +0000
Message-ID: <508450.rc3061162485@nixpkgs.nixlore.dev>
In-Reply-To: <508450.patch.d7b13db5771c@nixpkgs.nixlore.dev>
References: <508450@nixpkgs.nixlore.dev> <508450.patch.d7b13db5771c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508450#discussion_r3061162485
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlbird/package.nix b/pkgs/by-name/xm/xmlbird/package.nix
> @@ -1,35 +1,35 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "xmlbird";
>    version = "1.2.15";
>  
>    src = fetchurl {
> -    url = "https://birdfont.org/${pname}-releases/lib${pname}-${version}.tar.xz";
> -    sha256 = "sha256-8GX4ijF+AxaGGFlSxRPOAoUezRG6592jOrifz/mWTRM=";
> +    url = "https://birdfont.org/${finalAttrs.pname}-releases/lib${finalAttrs.pname}-${finalAttrs.version}.tar.xz";

```suggestion
    url = "https://birdfont.org/xmlbird-releases/libxmlbird-${finalAttrs.version}.tar.xz";
```
