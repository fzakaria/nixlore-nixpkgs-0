From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Tue, 18 Aug 2026 08:07:58 +0000
Message-ID: <453273.c5325395428@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-5325395428
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you require FIPS-approved functionality, it is essential to build your FIPS provider using one of the validated versions listed there. Normally, it is possible to utilize a FIPS provider constructed from one of the validated versions alongside libcrypto and libssl compiled from any release within the same **major release series**. This flexibility enables you to address bug fixes and CVEs that fall outside the FIPS boundary.

Yes, If I understand this correctly, a fips provider built using 3.1.2 can be used by other versions in the same major release: e.g. `3.4.6`, `3.5.7` (LTS), and `3.6.3`. But not for `4.0.1`, which released on June 9th this year.

The [openssl download page](https://openssl-library.org/source/) makes it more clear:

> Other OpenSSL Releases MAY use the validated FIPS provider, but **MUST NOT build and use their own FIPS provider**. For example you can build OpenSSL 3.4 and use the OpenSSL 3.0.9 FIPS provider with it.

So we could make a 3.1.2-built fips module available via `enableFIPS`, but only for 3.x versions.

@ShamrockLee @h0nIg
