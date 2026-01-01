From: "wadeduvall" <wadeduvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ltrace
Date: Thu, 01 Jan 2026 12:34:51 +0000
Message-ID: <475879.c3703651175@nixpkgs.nixlore.dev>
In-Reply-To: <475879@nixpkgs.nixlore.dev>
References: <475879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475879#issuecomment-3703651175
X-GitHub-Login: wadeduvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the following overlay as a workaround:

```nix
  ltrace-fix = final: _prev: {
    ltrace = _prev.ltrace.overrideAttrs {
      env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
    };
  };
```
