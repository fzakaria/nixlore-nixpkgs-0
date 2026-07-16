From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix build with poppler 26.06
Date: Thu, 16 Jul 2026 10:47:58 +0000
Message-ID: <542526.rc3594755560@nixpkgs.nixlore.dev>
In-Reply-To: <542526@nixpkgs.nixlore.dev>
References: <542526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542526#discussion_r3594755560
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdal/0002-poppler-add-compatibility-with-future-26.06-continuation.patch b/pkgs/by-name/gd/gdal/0002-poppler-add-compatibility-with-future-26.06-continuation.patch
> @@ -0,0 +1,29 @@
> [...]
> +@@ -1343,8 +1343,15 @@ std::map<CPLString, GDALPDFObject *> &GDALPDFDictionaryPoppler::GetValues()
> +     int nLength = m_poDict->getLength();
> +     for (i = 0; i < nLength; i++)
> +     {
> ++#if POPPLER_MAJOR_VERSION > 26 ||                                              \
> ++    (POPPLER_MAJOR_VERSION == 26 && POPPLER_MINOR_VERSION > 5) ||              \
> ++    (POPPLER_MAJOR_VERSION == 26 && POPPLER_MINOR_VERSION == 5 &&              \
> ++     POPPLER_MICRO_VERSION > 0)

Not sure, but would [`VERSION_GREATER`](https://cmake.org/cmake/help/latest/command/if.html#version-greater) make the version comparisons easier to read?
