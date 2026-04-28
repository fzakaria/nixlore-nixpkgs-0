From: "JustinKnueppel" <JustinKnueppel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Tue, 28 Apr 2026 20:53:22 +0000
Message-ID: <514113.c4338976393@nixpkgs.nixlore.dev>
In-Reply-To: <514113@nixpkgs.nixlore.dev>
References: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113#issuecomment-4338976393
X-GitHub-Login: JustinKnueppel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bernborgess I found that this comment from the earlier linked issue worked the best and allowed me to rebuild quickly without dropping Lutris or anything else https://github.com/NixOS/nixpkgs/issues/513245#issuecomment-4320293674

Here's the overlay for convenience

```nix
{
  nixpkgs.overlays = [
    (_: prev: {
      openldap = prev.openldap.overrideAttrs {
        doCheck = !prev.stdenv.hostPlatform.isi686;
      };
    })
  ];
}
```
