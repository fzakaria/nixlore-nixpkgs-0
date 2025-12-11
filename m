From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fooyin: add patch for Qt 6.10.1 compatibility
Date: Thu, 11 Dec 2025 19:15:07 +0000
Message-ID: <469724.rc2611772967@nixpkgs.nixlore.dev>
In-Reply-To: <469724.rc2608924752@nixpkgs.nixlore.dev>
References: <469724@nixpkgs.nixlore.dev> <469724.rc2608924752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469724#discussion_r2611772967
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
> @@ -77,6 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/fooyin/fooyin/commit/7b171c0da2b9289468696424fe51f76e1c365bb5.patch";
>        hash = "sha256-Uvggz2F6DuWYAg20qi8uHkshzCnTLrchambQ/yDyIfA=";
>      })
> +    (fetchpatch {
> +      name = "fix-compatibility-with-qt-6.10.1.patch";

@Aleksanaa Can I use here  postPatch instead, the fix seems simple enough for that.  I am just not sure what is best practice in nixpkgs.

something like this

```nix
# Fix compatibility with Qt 6.10.1 - remove after next release
postPatch = ''
  substituteInPlace src/utils/starrating.cpp \
    --replace-fail '.arg(alignment);' '.arg(alignment.toInt());'
'';
```
