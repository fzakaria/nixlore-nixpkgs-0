From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openldap-2.6.13: test017-syncreplication-refresh fails, breaks lutris/wine/bottles
Date: Fri, 15 May 2026 22:08:33 +0000
Message-ID: <516392.c4464151527@nixpkgs.nixlore.dev>
In-Reply-To: <516392@nixpkgs.nixlore.dev>
References: <516392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516392#issuecomment-4464151527
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if you're running into this while trying to use unstable, and you use the workaround given in the report (setting doCheck = false), this will cause a huge amount of your system to be rebuilt from scratch. There is a different overlay possible which will rebuild fewer things:
```
        openldap =
          if prev.stdenv.hostPlatform.system == "i686-linux" then
            prev.openldap.overrideAttrs (oldAttrs: {
              doCheck = false;
            })
          else
            prev.openldap;
```

This rebuilds much less of the system. The x86_64 version is in cache so you do not need to skip the tests for it, at least with nixos-unstable as of writing, da5ad661ba4e5ef59ba743f0d112cbc30e474f32.
