From: "cramt" <cramt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris-free
Date: Wed, 29 Apr 2026 07:38:16 +0000
Message-ID: <513245.c4341744068@nixpkgs.nixlore.dev>
In-Reply-To: <513245@nixpkgs.nixlore.dev>
References: <513245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513245#issuecomment-4341744068
X-GitHub-Login: cramt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming the openldap test workaround from @cmspam fixes the lutris build for me. Applied as a flake overlay:

```nix
(final: prev: {
  openldap = prev.openldap.overrideAttrs (_: {
    doCheck = false;
  });
})
```
