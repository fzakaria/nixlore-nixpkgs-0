From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 11:05:05 +0000
Message-ID: <591713.rc4798951776@nixpkgs.nixlore.dev>
In-Reply-To: <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4798951776
X-GitHub-Login: Mistyttm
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

This is an enormous postInstall script. Too big to be inline imo

Would it be possible for you to do two things
1) try to simplify the script, there's so much here its very difficult to go through and
2) if the script cannot be shrunk, maybe it would be a good idea to have it in a seperate file? It is enormous. But maybe someone else has a better idea on that
