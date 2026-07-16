From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix build with poppler 26.06
Date: Thu, 16 Jul 2026 10:43:03 +0000
Message-ID: <542526.rc3594721621@nixpkgs.nixlore.dev>
In-Reply-To: <542526@nixpkgs.nixlore.dev>
References: <542526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542526#discussion_r3594721621
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdal/0001-poppler-add-compatibility-with-future-26.06.patch b/pkgs/by-name/gd/gdal/0001-poppler-add-compatibility-with-future-26.06.patch
> @@ -0,0 +1,70 @@
> [...]
> +   if ("${Poppler_VERSION_MINOR}" MATCHES "0?[0-9]+")
> +     string(REGEX REPLACE "0?([0-9]+)" "\\1" Poppler_VERSION_MINOR ${Poppler_VERSION_MINOR})
> +   endif ()
> ++  string(REGEX REPLACE "^[0-9]+\\.[0-9]+\\.([0-9]+)" "\\1" Poppler_VERSION_MICRO ${Poppler_VERSION_STRING})
> ++  # Strip leading zero
> ++  if ("${Poppler_VERSION_MICRO}" MATCHES "0?[0-9]+")
> ++    string(REGEX REPLACE "0?([0-9]+)" "\\1" Poppler_VERSION_MICRO ${Poppler_VERSION_MICRO})
> ++  endif ()

You can strip the initial zero(s) in the initial regex:


```suggestion
+  string(REGEX REPLACE "^[0-9]+\\.[0-9]+\\.0*([0-9]+)" "\\1" Poppler_VERSION_MICRO ${Poppler_VERSION_STRING})
```
