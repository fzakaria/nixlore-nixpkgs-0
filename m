From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang-language-platform: update script with OTP version support
Date: Mon, 11 Aug 2025 15:56:27 +0000
Message-ID: <432544.rc2267231273@nixpkgs.nixlore.dev>
In-Reply-To: <432544.patch.a3ff5796b7d8@nixpkgs.nixlore.dev>
References: <432544@nixpkgs.nixlore.dev> <432544.patch.a3ff5796b7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432544#discussion_r2267231273
X-GitHub-Login: adamcstephens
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

I don't see how this can work.

```
nix-repl> lib.getVersion erlang
"27.3.4.2"

nix-repl> lib.getVersion erlang_28
"28.0.2"
```

It would be best if we can tie this to major OTP versions and not point releases. If a new point release comes out, we don't want this package to be broken until upstream puts out a new release.

```
nix-repl> lib.versions.major erlang.version
"27"
```
