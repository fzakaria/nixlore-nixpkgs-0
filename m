From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx17: build with gradle_8
Date: Tue, 06 Jan 2026 15:57:02 +0000
Message-ID: <477305.rc2665410660@nixpkgs.nixlore.dev>
In-Reply-To: <477305.patch.e6d948c3e33c@nixpkgs.nixlore.dev>
References: <477305@nixpkgs.nixlore.dev> <477305.patch.e6d948c3e33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477305#discussion_r2665410660
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
> @@ -76,11 +74,28 @@ stdenv.mkDerivation {
> [...]
>          ./17/patches/backport-ffmpeg-6-support-jfx11.patch
>          ./17/patches/backport-ffmpeg-7-support-jfx11.patch
> +
> +        # Build with Gradle 8
> +        (fetchpatch2 {
> +          # Yes, this patch taken from the jfx21u repo is intended to be
> +          # applied to jfx17.
> +          url = "https://github.com/openjdk/jfx21u/commit/7f704c24c2238f9d7bb744a20667a8c1337decc6.patch";

```suggestion
          url = "https://github.com/openjdk/jfx21u/commit/7f704c24c2238f9d7bb744a20667a8c1337decc6.patch?full_index=1";
```
And regenerate the hash. #257446
