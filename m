From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 12:35:16 +0000
Message-ID: <591713.rc4799861383@nixpkgs.nixlore.dev>
In-Reply-To: <591713.rc4798951776@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.rc4798951776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4799861383
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -187,16 +258,175 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # OBS's frameworks and libraries, its plugins and Lua's module (which it
> +  # looks for with the plugins), and CEF with its helpers. The install names
> +  # that point into the build tree then go through the bundle's rpaths, and
> +  # the Info.plist gets what Xcode would generate, the microphone's and the
> +  # camera's usage among it. Qt's plugins go with OBS's, where the bundle's
> +  # qt.conf has Qt look for them.
> +  postInstall = lib.optionalString isDarwin (
> +    ''

I tried to simplify postInstall script to about 30 lines. I think this should be suitable maybe?
