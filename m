From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: 6.13.2 -> 7.0.1
Date: Fri, 27 Nov 2026 15:09:54 +0000
Message-ID: <579758.rc4720989107@nixpkgs.nixlore.dev>
In-Reply-To: <579758.patch.4ab60fd76d44@nixpkgs.nixlore.dev>
References: <579758@nixpkgs.nixlore.dev> <579758.patch.4ab60fd76d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579758#discussion_r4720989107
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -90,19 +115,42 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    libxkbcommon
> +    libxrandr
> +    libxshmfence
> +    nspr
> +    nss
> +    pango
> +    udev
> +    libpulseaudio

These were for the bundled CEF. CEF is prebuilt and finds its dependencies through its own runpath, so I don't think the build needs them. Does it build and run with the following?

```suggestion
    glib-networking
    libayatana-appindicator
```
