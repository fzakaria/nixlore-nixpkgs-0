From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: RFC: change `Machine.systemctl` to use `Machine.succeed`
Date: Sun, 20 Sep 2026 13:18:46 +0000
Message-ID: <440661.r5260666551@nixpkgs.nixlore.dev>
In-Reply-To: <440661@nixpkgs.nixlore.dev>
References: <440661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440661#pullrequestreview-5260666551
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not tested yet.

I think it's what we wanted, however this method has some use, esp. for talking to user-level daemon instances, so the least we should be doing is adding an `allow_failure` argument that falls back to `self.execute` when `True`.

Re. breaking, I'm unsure: this seems like the right thing to do and something I'd consider rarely enough to be used with a failing call, so we're probably fine. Curious to learn what the others think though.
