From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Fri, 23 Oct 2026 12:24:48 +0000
Message-ID: <576266.c6364807874@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6364807874
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So that means, we should aim for https://github.com/AaronErhardt/tuxedo-rs to make a new tag / release that we can version bump here in nixpkgs to properly solve it?

From what I understand, a release would be the cleanest way. But the fix consists of two small commits to a single file (from AaronErhardt/tuxedo-rs#184 and AaronErhardt/tuxedo-rs#185), and both apply cleanly to 0.3.1 as patches. 0.3.1 with these builds on nixos-unstable with the existing `cargoHash` (neither commit touches the dependencies):

```nix
patches = [
  (fetchpatch {
    url = "https://github.com/AaronErhardt/tuxedo-rs/commit/43c10db8c7796bd0533c2ceb10fe8adaa5ba8b2b.patch";
    hash = "sha256-5k2RrfgW0eFxOUJgQ5Y1qYujnJVBDFNDDP9NLd9pppQ=";
  })
  (fetchpatch {
    url = "https://github.com/AaronErhardt/tuxedo-rs/commit/bfadc2e6cfd4b12dd7c14009d121262ea4b48f5d.patch";
    includes = [ "tuxedo_ioctl/*" ];
    hash = "sha256-+F4I2lG1WuRuA2wnC/kff31Th2CM/6EfnUkqMsbK4+g=";
  })
];
```

These are the only changes to the hardware layer since 0.3.1, so the fan detection then matches main, which I tested on my own InfinityBook Pro AMD Gen10. So nixpkgs could apply these patches downstream to fix the throttling issue that would be introduced once `tuxedo-drivers` gets bumped to 4.25.0 and to get the second fan running at all (which is already a problem right now).

Side note: since this concerns `tuxedo-rs` and not `tuxedo-drivers`, it should probably be a separate PR.
