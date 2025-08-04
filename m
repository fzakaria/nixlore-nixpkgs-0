From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] homepage-dashboard: 1.3.2 -> 1.4.6
Date: Mon, 04 Aug 2025 20:22:38 +0000
Message-ID: <430906.c3152240555@nixpkgs.nixlore.dev>
In-Reply-To: <430906@nixpkgs.nixlore.dev>
References: <430906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430906#issuecomment-3152240555
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to bisect this a little. As far as I can tell:

- ✅ Tests pass for 1.3.2
- ✅ Tests pass for 1.4.0
- ❌ Tests do not pass for 1.4.1

Which leads me to believe it's something in this changelog that broke us: https://github.com/gethomepage/homepage/compare/v1.4.0...v1.4.1

And if I were to guess, it's most likely to be the [change to index.jsx](https://github.com/gethomepage/homepage/compare/v1.4.0...v1.4.1#diff-7d335d9933a2a7bd080525968146ecbe3728a087fc5835a439dad04beba2435a) but I haven't got around to figuring out if that's it yet.
