From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 8.16.2 -> 9.4.0; python3.13 -> python3.14; fix build
Date: Tue, 03 Mar 2026 21:29:50 +0000
Message-ID: <494483.c3993649331@nixpkgs.nixlore.dev>
In-Reply-To: <494483@nixpkgs.nixlore.dev>
References: <494483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494483#issuecomment-3993649331
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see a problem, as long as the change won't break the build when it does hit master and cause an immediate build failure that needs to be resolved, letting us just remove the fix when we next update.

We should be fine there as the path to qmake isn't changing (the workaround here just correctly sets the `QMAKE` environment variable).

> I don't think it is appropriate, a major version bump, along with noted new features isn't stable, the interface is changing, and it isn't just patches and bug fixes. This is why I didn't backport the 8.16 update to staging, new ai features.

Fair enough, but  we'll need to backport patches to fix https://github.com/NixOS/nixpkgs/issues/494339, https://github.com/NixOS/nixpkgs/issues/494340, and https://github.com/NixOS/nixpkgs/issues/495148.
