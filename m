From: "what-the-functor" <what-the-functor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils: build failure
Date: Wed, 11 Feb 2026 10:20:19 +0000
Message-ID: <488689.c3883511744@nixpkgs.nixlore.dev>
In-Reply-To: <488689@nixpkgs.nixlore.dev>
References: <488689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488689#issuecomment-3883511744
X-GitHub-Login: what-the-functor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here’s an overlay that simply reverts back to the 2.6 release, keeping all patches.

> [!NOTE]
>  I haven’t tested that the CVE patches actually fix 2.6.

```nix
(self: super: {
  inetutils = super.inetutils.overrideAttrs (attrs: rec {
    version = "2.6";
    src = super.fetchurl {
      url = "mirror://gnu/${attrs.pname}/${attrs.pname}-${version}.tar.xz";
      hash = "sha256-aL7b/q9z99hr4qfZm8+9QJPYKfUncIk5Ga4XTAsjV8o=";
    };
  });
})
```
