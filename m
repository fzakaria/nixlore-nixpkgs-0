From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] nixos/apparmor: fix lsm loading order
Date: Fri, 26 Jun 2026 09:22:05 +0000
Message-ID: <535329.c4808234471@nixpkgs.nixlore.dev>
In-Reply-To: <535329@nixpkgs.nixlore.dev>
References: <535329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535329#issuecomment-4808234471
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The thing being changed is the apparmor profile of incus. The underlying problem is in LSM loading order if apparmor is loaded after bpf while audit is also enabled, breaking audit somehow (for all users of apparmor+audit, not just incus users).

To note, it is not necessarily just audit. BPF/LSM have an early return mechanism such that if a security feature fails at a "lower level" module, it will not be passed on to the next module. I believe Apparmor relies on certain calls terminating at it's level in the LSM stack, but they were getting intercepted by BPF. This could mean that other things were being masked by BPF as well.

> We have a choice to make between removing the (arguably broken) incus apparmor profile (technically changing behavior of incus in the process), or running with a broken LSM interaction for half a year. Neither is great.

To some degree, there is a temporary fix that could be recommended which I have now mentioned in the original issue.

That being:

```nix
security.lsm = lib.mkBefore [ "apparmor" ];
```

Perhaps we could recommend this temporary fix elsewhere (a warning maybe? Not sure if there is precedent for that) until 26.11.

Personally, I see incusd + apparmor + audit as more niche than just apparmor + audit, and therefore would be more pro-merging.

Sorry if there's any weird formatting I am writing on my phone.
