From: "mpleune-prattmiller" <mpleune-prattmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Wed, 27 May 2026 19:34:24 +0000
Message-ID: <513551.c4558019885@nixpkgs.nixlore.dev>
In-Reply-To: <513551@nixpkgs.nixlore.dev>
References: <513551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513551#issuecomment-4558019885
X-GitHub-Login: mpleune-prattmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did something change again? We see 403s even with this version.
> 
> Edit: ah, it was `importCargoLock`

I'm also running into this, starting today, with importCargoLock too. My build was using fetchurl with a `curl/*` user agent for `https://crates.io/api/v1/crates/buddy_system_allocator/0.10.0/download`. Seems like crates.io is blocking any user agent that starts with "curl" for me. Also blocking empty user agents. I can set it to random text and get through.

Also confusing, when using older curl (nixpkgs from a few months ago, `8.17.0` I get a `curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)` error, even though changing only the user agent with an overlay hack fixes it! also using newer curl (`8.19.0`) causes the real 403 error to show up. That's crazy...

Should we put through another PR for `importCargoLock`?

Edit: steering discussion back to the general PR rather than this backport: https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4558034246
