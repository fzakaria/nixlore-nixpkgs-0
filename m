From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radio-active: init at 2.9.1
Date: Tue, 09 Sep 2025 19:12:21 +0000
Message-ID: <441029.c3271964545@nixpkgs.nixlore.dev>
In-Reply-To: <441029@nixpkgs.nixlore.dev>
References: <441029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441029#issuecomment-3271964545
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for providing an example of the form for the code ya find acceptable!

Tragically, the function now seems to be a problem, because at run-time it be popping errors like;

```
[!!!!!]  | FFplay not found, install it first please
```

...  I'll fiddle about with the `postPatch` trick ya shared on my end and, hopefully, we can have something that builds `&&` runs `&&` is acceptable _soon™_ (-;

---

## Edit 2025-09-09 19:23 UTC

More of a note to future self, and maybe other maintainers, this run-time error seems to (as of `deep5050/radio-active`:`d5096a675ecaab79b29e2d6a3e099f541ac6560b`) seems to pop from the following locations;

- `radioactive/ffplay.py` line `50`
- `radioactive/mpv.py` line `15`
- `radioactive/vlc.py` line `15`

...  each one likely will require _special_ treatment to satisfy `self.exe_path` checks.

Currently I'm gonna focus making the `ffplay`/`fmpeg` happy, because adding something like `enableMpv` and similar logic to the `package.nix` file feels messy.

## Edit 2025-09-09 19:57 UTC

It works on my device (-!
>  err well... _mostly_...  there are occasional connection errors with stations that played yesterday, but I'm inclined to point fingers of blame at the station hosts before pointing at code alterations ya suggested

Please do let me know when/if I should squash commit history and I'll do my best to be swift about that
