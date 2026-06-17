From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.17.1 -> 2.18.1
Date: Wed, 17 Jun 2026 11:57:11 +0000
Message-ID: <524903.c4729693130@nixpkgs.nixlore.dev>
In-Reply-To: <524903@nixpkgs.nixlore.dev>
References: <524903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524903#issuecomment-4729693130
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says it broke `appstream` in `staging` as:

```
../compose/asc-font.c: In function 'asc_font_load_fontconfig_data_from_file':
../compose/asc-font.c:207:20: error: implicit declaration of function 'FcFreeTypeQuery' [-Wimplicit-function-declaration]
  207 |         fpattern = FcFreeTypeQuery ((const guchar *) fname, 0, NULL, &c);
      |                    ^~~~~~~~~~~~~~~
../compose/asc-font.c:207:18: error: assignment to 'FcPattern *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
  207 |         fpattern = FcFreeTypeQuery ((const guchar *) fname, 0, NULL, &c);
      |                  ^
```
