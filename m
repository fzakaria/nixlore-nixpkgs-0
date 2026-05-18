From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: switch to binaries from npm
Date: Mon, 18 May 2026 10:08:16 +0000
Message-ID: <521496.c4476597541@nixpkgs.nixlore.dev>
In-Reply-To: <521496@nixpkgs.nixlore.dev>
References: <521496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521496#issuecomment-4476597541
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@isabelroses Fixed the update script and I decided to look at the bun derivation to see if we can use autoPatchelf. We now do that instead + we patch `/usr/lib/libicucore.A.dylib` on darwin like we do for bun:

```
❯ otool -L /nix/store/ar4f50f8jksljinhzdbj89wlqg70rj2i-amp-cli-0.0.1779094967-g3f6594/libexec/amp-cli/amp
/nix/store/ar4f50f8jksljinhzdbj89wlqg70rj2i-amp-cli-0.0.1779094967-g3f6594/libexec/amp-cli/amp:
	/nix/store/92rbp5p8ivm2dzslkfvdwgwb5afc9r9p-ICU-76104.4/lib/libicucore.A.dylib (compatibility version 1.0.0, current version 74.2.0)
	/usr/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 1800.105.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1351.0.0)
```

Squashed the commits.
