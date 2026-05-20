From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.4
Date: Wed, 20 May 2026 11:19:11 +0000
Message-ID: <505244.rc3273462814@nixpkgs.nixlore.dev>
In-Reply-To: <505244.rc3255276880@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev> <505244.rc3255276880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244#discussion_r3273462814
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -354,8 +318,8 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru = {
>      # The declarations for `gimp-with-plugins` wrapper,
>      # used for determining plug-in installation paths
> -    majorVersion = "${lib.versions.major finalAttrs.version}.0";
> -    targetLibDir = "lib/gimp/${finalAttrs.passthru.majorVersion}";
> +    majorVersion = "${lib.versions.major finalAttrs.version}.2";
> +    targetLibDir = "lib/gimp/${lib.versions.major finalAttrs.version}.0";

Sorry, I meant `majorVersion` should remain 3.0 as it represents the API version.

Or even better rename it and split it:

```suggestion
    apiVersion = "${lib.versions.major finalAttrs.version + if lib.versions.minor finalAttrs.version == "99" then 1 else 0}.0";
    appVersion = lib.versions.majorMinor finalAttrs.version;
    majorVersion = lib.warn "gimp.majorVersion is deprecated in favour of gimp.apiVersion and gimp.appVersion" finalAttrs.passthru.apiVersion;
    targetLibDir = "lib/gimp/${finalAttrs.passthru.apiVersion}";
```

to reflect what meson does:

https://gitlab.gnome.org/GNOME/gimp/-/blob/0f0894e791ff79b64b5e71ed560a7f26cec32f65/meson.build#L88
https://gitlab.gnome.org/GNOME/gimp/-/blob/0f0894e791ff79b64b5e71ed560a7f26cec32f65/meson.build#L64
