From: "ogdenwebb" <ogdenwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.discover: fwupd should be optional dependency
Date: Thu, 04 Jun 2026 13:42:19 +0000
Message-ID: <484054.c4622697257@nixpkgs.nixlore.dev>
In-Reply-To: <484054@nixpkgs.nixlore.dev>
References: <484054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484054#issuecomment-4622697257
X-GitHub-Login: ogdenwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to publish my workaround. The example above doesn't work for me, but I add the following in my nixpkgs.overlays

```
  (final: prev: {
    kdePackages = prev.kdePackages.overrideScope (kde-final: kde-prev: {
      discover = kde-prev.discover.overrideAttrs (old: {
        buildInputs = builtins.filter (pkg: pkg != prev.fwupd) old.buildInputs;

        cmakeFlags = (old.cmakeFlags or []) ++ [
          "-DDISABLE_FWUPD=ON"
        ];
      });
    });

``` 

It will build package from source, but at least it works correctly.
