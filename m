From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang-language-platform: update script with OTP version support
Date: Tue, 12 Aug 2025 00:09:53 +0000
Message-ID: <432544.rc2268268784@nixpkgs.nixlore.dev>
In-Reply-To: <432544.rc2267231273@nixpkgs.nixlore.dev>
References: <432544@nixpkgs.nixlore.dev> <432544.rc2267231273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432544#discussion_r2268268784
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/erlang-language-platform/package.nix b/pkgs/by-name/er/erlang-language-platform/package.nix
> @@ -3,29 +3,41 @@
> [...]
> +  platform =
>      if stdenv.hostPlatform.isDarwin then
> -      "macos-${arch}-apple-darwin"
> +      "elp-macos-${arch}-apple-darwin"
>      else
> -      "linux-${arch}-unknown-linux-gnu";
> +      "elp-linux-${arch}-unknown-linux-gnu";
> +  otp_version = "otp-${lib.getVersion erlang}";

It was only matching on the major and minor version by using the elp release name, so any patch or point versions were ignored. i.e. `
elp-linux-aarch64-unknown-linux-gnu-otp-28` from hashes.json would match against the string built here `elp-linux-aarch64-unknown-linux-gnu-otp-28.0.2`. I've inverted the logic to prefix match with just the major version against hashes.json.
