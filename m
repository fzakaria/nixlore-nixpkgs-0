From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/php-fpm: socket activate all units
Date: Thu, 22 Jan 2026 23:23:22 +0000
Message-ID: <481526.c3787261710@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526#issuecomment-3787261710
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a question about whether they do so or why we're doing it despite this suggestion? In the latter case, I'd have strong reservations about this chyange.

a few years back i did extensive testing on running `php-fpm` with socket activation and overall it was pretty solid - the complications come up because of our module as well as the `systemd` restarting logic... maybe things improved since then, i'm not sure... i recall issues about the socket not restarting if the specified user was changed maybe

regardless... this is great functionality, though i'm not entirely convinced it meshes well with this module, which is why i abandoned my work a few year back and just ran my own model for php-fpm (back then)

i'm not sure how we can convince ourselves we aren't breaking any major setup using this module... maybe we can't, which isn't necessarily a show stopper... but i would like a way to opt out of this so we don't hard block any users, right?

---

i'm not overly invested for or against this change, but i just think we should be cautious about it - as far as i know no other linux distribution uses socket activation in their shipped `php-fpm`... makes you wonder why, right? :thinking:
