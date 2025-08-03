From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: xslt rendering broken, gives white (blank) page
Date: Sun, 03 Aug 2025 15:48:08 +0000
Message-ID: <430666.c3148506693@nixpkgs.nixlore.dev>
In-Reply-To: <430666@nixpkgs.nixlore.dev>
References: <430666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430666#issuecomment-3148506693
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to reproduce this with `chromium` `138.0.7204.183` on `release-25.05` but not on `master`.

I expect this is because #418055 already reached `master` (and the unstable channels), but its backport #422011 is still in `staging-next-25.05` (#429274).

We could temporarily move `chromium` (and all of `electron-source`) away from our `libxslt` and `libxml` to the vendored versions, but I would prefer if we don't. At least not for this short period. I would blindly guess this time's `staging-next-25.05` cycle will reach `release-25.05` in roughtly a week from now.

I will start two `chromium` builds in the meantime to validate the theory.
