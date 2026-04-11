From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_8: fix vulkan vp9
Date: Sat, 11 Apr 2026 16:13:41 +0000
Message-ID: <508756.rc3068259119@nixpkgs.nixlore.dev>
In-Reply-To: <508756.patch.68bb68bb7adb@nixpkgs.nixlore.dev>
References: <508756@nixpkgs.nixlore.dev> <508756.patch.68bb68bb7adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508756#discussion_r3068259119
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -509,6 +509,13 @@ stdenv.mkDerivation (
>            url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/d1ed5c06e3edc5f2b5f3664c80121fa55b0baa95";
>            hash = "sha256-2NVkIhQVS1UQJVYuDdeH+ZvWYKVbtwW9Myu5gx7JnbA=";
>          })
> +      ]
> +      ++ optionals (lib.versionAtLeast version "8.0" && lib.versionOlder version "8.1") [

```suggestion
      ++ optionals (lib.versionAtLeast version "8.0") [
```

Let it fail
