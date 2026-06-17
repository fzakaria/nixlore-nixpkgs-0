From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Handle dbus errors
Date: Wed, 17 Jun 2026 22:50:10 +0000
Message-ID: <528308.r4520141755@nixpkgs.nixlore.dev>
In-Reply-To: <528308@nixpkgs.nixlore.dev>
References: <528308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528308#pullrequestreview-4520141755
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good in general, but the two if statements that `bail!()` on `process()` returning `false` are wrong.

I also wonder why your systemd-logind seems to be crashing. I don't think that this is a widespread problem since I'm sure there would've been more reports on github/matrix/discourse in that case, given that most NixOS users will be using switch-to-configuration very often.
So while this indeed fixes a bug in s-t-c, I think there is also something unusual going on on your system that you might still want to dig into.
