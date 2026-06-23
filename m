From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: fix riscv64-linux build
Date: Tue, 23 Jun 2026 13:42:06 +0000
Message-ID: <533657.rc3460210744@nixpkgs.nixlore.dev>
In-Reply-To: <533657.rc3447547832@nixpkgs.nixlore.dev>
References: <533657@nixpkgs.nixlore.dev> <533657.rc3447547832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533657#discussion_r3460210744
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -18,6 +18,7 @@
>    rtmpSupport ? true,
>    withAlias ? false, # Provides bin/youtube-dl for backcompat
>    withSecretStorage ? !stdenvNoCC.hostPlatform.isDarwin,
> +  buildManpage ? !stdenvNoCC.buildPlatform.isRiscV64,

That suggestion won't work, since pandoc can also be cross compiled and thus has `lib.platforms.all`. Correct is to do the following

```suggestion
  buildManpage ? buildPackages.pandoc.compiler.bootstrapAvailable,
```
