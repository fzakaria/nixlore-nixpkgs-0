From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_8{,-headless,-full}: init at 8.0
Date: Fri, 22 Aug 2025 22:16:33 +0000
Message-ID: <435958.rc2294843316@nixpkgs.nixlore.dev>
In-Reply-To: <435958.patch.ded0cc94eefe@nixpkgs.nixlore.dev>
References: <435958@nixpkgs.nixlore.dev> <435958.patch.ded0cc94eefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435958#discussion_r2294843316
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -152,6 +154,7 @@
>    withVulkan ? withHeadlessDeps && !stdenv.hostPlatform.isDarwin,
>    withVvenc ? withFullDeps && lib.versionAtLeast version "7.1", # H.266/VVC encoding
>    withWebp ? withHeadlessDeps, # WebP encoder
> +  withWhisper ? withFullDeps && !stdenv.hostPlatform.isDarwin && lib.versionAtLeast version "8.0",

Builds fine on darwin.
```suggestion
  withWhisper ? withFullDeps && lib.versionAtLeast version "8.0",
```
