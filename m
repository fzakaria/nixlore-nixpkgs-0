From: "kivikakk" <kivikakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: fix build
Date: Tue, 21 Apr 2026 12:51:11 +0000
Message-ID: <512001.c4288658067@nixpkgs.nixlore.dev>
In-Reply-To: <512001@nixpkgs.nixlore.dev>
References: <512001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512001#issuecomment-4288658067
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @afontaine!

> the build and upgrade bump should be fixed by #511943 It took so long because I had to get some build modifications merged upstream.

At the very least, we still would need to remove the `meta.broken` line, i.e.

```nix
    broken = stdenv.hostPlatform.isDarwin;
```

as at present the package as of #511943 still is not permitted to build on Darwin. I just tried building from your branch with the above line removed and it worked great :v: so I'll submit a suggestion over there!

Closing in favour of #511943.
