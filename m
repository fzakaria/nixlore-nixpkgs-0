From: "altano" <altano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: 25.11 database migration race condition
Date: Thu, 04 Dec 2025 06:47:45 +0000
Message-ID: <465573.c3610560897@nixpkgs.nixlore.dev>
In-Reply-To: <465573@nixpkgs.nixlore.dev>
References: <465573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465573#issuecomment-3610560897
X-GitHub-Login: altano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My change might have an issue when:

1) you’re NOT migrating the db, so startup is very fast and
2) you’ve configured the gui to be disabled

My script gets stuck on waiting for the gui to respond but syncthing already started with the gui off. Same race condition, reverse order.

I’m honestly not sure how to fix the coordination of these things properly, but your two choices are:

1) Add my script above when upgrading from syncthing 1 to 2, then delete after the db migration.
OR
2) leave my script in place and configure syncthing to always have the gui enabled on localhost

1 lets you disable the gui if you feel strongly about that.

2 is better at having no race conditions and should work better, but requires the gui be enabled
