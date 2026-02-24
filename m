From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnutls (cross compiled to aarch64 from x86_64)
Date: Tue, 24 Feb 2026 02:39:56 +0000
Message-ID: <493526.c3948559395@nixpkgs.nixlore.dev>
In-Reply-To: <493526@nixpkgs.nixlore.dev>
References: <493526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493526#issuecomment-3948559395
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is an upstream packaging issue (missing file from the release tarball): https://gitlab.com/gnutls/gnutls/-/issues/1797

Using this overlay fixes the issue:

```nix
(final: prev: {
  gnutls = prev.gnutls.overrideAttrs (prevAttrs: {
    postPatch = prevAttrs.postPatch + ''
      touch doc/stamp_error_codes
    '';
  }); 
})  
```
