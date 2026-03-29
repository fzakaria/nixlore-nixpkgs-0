From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba: nmbd crashes on startup
Date: Sun, 29 Mar 2026 19:21:38 +0000
Message-ID: <502964.c4150911395@nixpkgs.nixlore.dev>
In-Reply-To: <502964@nixpkgs.nixlore.dev>
References: <502964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502964#issuecomment-4150911395
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to the point where I started to take a look at what was left, thought https://github.com/NixOS/nixpkgs/pull/473648 looked the most suspicous, and when I use 

```
  overlay-samba = final: prev: {
    samba = prev.samba.overrideAttrs (prevAttrs: {
      hardeningDisable = prevAttrs.hardeningDisable or [ ] ++ [ "strictflexarrays1" ];
    });
  };
```

I can reboot and the service no longer crashes. If anyone here can verify that https://github.com/NixOS/nixpkgs/pull/504784 fixes things, that'd be great.
