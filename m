From: "BenZuckier" <BenZuckier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolvconf: check if posix acl is supported or fallback
Date: Wed, 11 Nov 2026 03:31:29 +0000
Message-ID: <586540.c6786177476@nixpkgs.nixlore.dev>
In-Reply-To: <586540@nixpkgs.nixlore.dev>
References: <586540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586540#issuecomment-6786177476
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would like to add an nspawn test like:

```nix
containers.foo =
    { ... }:
    {
      security.wrappers = { };
      networking.resolvconf.enable = true;
    };
  testScript = ''
    foo.wait_for_unit("resolvconf.service")
  '';
```

but i don't know where/how.  
If someone could point me in the right direction that would be great.
Thank you.

EDIT: solved, thanks
