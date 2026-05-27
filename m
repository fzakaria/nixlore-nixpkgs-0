From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Wed, 27 May 2026 21:11:27 +0000
Message-ID: <523139.rc3313868510@nixpkgs.nixlore.dev>
In-Reply-To: <523139@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3313868510
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix

> I'm sorry @mdaniels5757 but I can't reproduce the failures you're reporting at all. Both nixpkgs-review and manually building the packages succeed and I even have sandbox = true on my darwin machine 😭 I don't understand how this is possible...

I just reproduced it on the same machine with `--build-args="--option sandbox true"`. But it doesn't happen with the sandbox disabled, so maybe just disable the test?

```suggestion
    "*/QuicClientTransportIntegrationTest.TestStatelessResetToken/*"
    "*/QuicTransportFunctionsTest.WriteLimitBytRttFraction/*"
  ];
```
