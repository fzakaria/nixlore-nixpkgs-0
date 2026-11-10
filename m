From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.29.2 -> 0.30.0
Date: Tue, 10 Nov 2026 16:49:31 +0000
Message-ID: <585536.rc4527785257@nixpkgs.nixlore.dev>
In-Reply-To: <585536.patch.109c92c77d85@nixpkgs.nixlore.dev>
References: <585536@nixpkgs.nixlore.dev> <585536.patch.109c92c77d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585536#discussion_r4527785257
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -47,22 +49,76 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    src = fetchurl {
> +      url = "https://github.com/jkriege2/JKQtPlotter/archive/d9b6f18eac22f5e9959a5415d7ba0d8780f24585.tar.gz";
> +      hash = "sha256-5kcWkywuVulwQby026vnyQRep9YK3cTts47tQ0JShug=";
> +    };
> +    prePatch = ''
> +      find cmake lib -type f \( -name '*.cmake' -o -name '*.txt' -o -name '*.h' -o -name '*.cpp' \) \
> +        -exec sed -i 's/\r$//' {} +
> +    '';

```suggestion
    prePatch = ''
      dos2unix \
        lib/jkqtcommon/CMakeLists.txt \
        lib/jkqtcommon/jkqtpbasicimagetools.cpp \
        lib/jkqtcommon/jkqtpdebuggingtools.cpp \
        lib/jkqtcommon/jkqttools.cpp \
        lib/jkqtcommon/jkqttools.h \
        lib/jkqtmathtext/CMakeLists.txt
    '';
```
