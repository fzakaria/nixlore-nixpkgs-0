From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Sat, 21 Nov 2026 04:41:35 +0000
Message-ID: <591148.c7057419980@nixpkgs.nixlore.dev>
In-Reply-To: <591148@nixpkgs.nixlore.dev>
References: <591148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591148#issuecomment-7057419980
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the cached build you must set services.paperless.tesseractLanguages to null.

Noted.

> That error did not happen for me. Is it flaky and only happens sometimes?

Hard to say. I did:

```nix
package = pkgs.paperless-ngx.overrideAttrs {
      doCheck = false;
    };
```
to try and skip the check phase, but I'm not sure if I had the right attribute - `nh` told me `pyTestCheckPhase` still ran. With the override it built fine, however.

Otherwise it seemed pretty consistent; it happened every time I tried to switch across multiple different versions as mentioned above
