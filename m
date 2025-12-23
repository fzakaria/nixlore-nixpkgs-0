From: "redbeardymcgee" <redbeardymcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Tue, 23 Dec 2025 17:37:59 +0000
Message-ID: <433058.c3687448522@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3687448522
X-GitHub-Login: redbeardymcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if there's a better way to resolve the apps.json thing than just using `applications.apps` in my config directly. I do not actually want a writable apps.json file at all. Probably you could use a `mkForce` to override the default setting, which may work.

Remove the `capSysAdmin` attr as well. I can't find any value demonstrated by enabling it, and it just breaks launching steam. It works fine for me now, but only if steam is not already running. If it is running, big picture won't launch, but if it's not running then it can easily be launched with `-gamepadui` or `-bigpicture`.
