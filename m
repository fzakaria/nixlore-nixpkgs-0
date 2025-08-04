From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: increase the maximum length of test logs
Date: Mon, 04 Aug 2025 08:20:28 +0000
Message-ID: <430767.c3149601209@nixpkgs.nixlore.dev>
In-Reply-To: <430767@nixpkgs.nixlore.dev>
References: <430767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430767#issuecomment-3149601209
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I didn't realize that option existed. :D 

All the information should be stored in the testlog file inside the meson-logs directory. Is that suitable for your use case?

Btw: 

> Meson really doesn’t want us to get useful information from test failures! 

Eh, this is... very much a matter of opinion. And the test frameworks you use. The cause of a failure is quite likely to appear somewhere in the last hundred lines of an individual test output -- but multi-test protocols (subtests) throw that off and meson should really refrain from printing successful subtests at all, when printing a subtest failure. And then it can print the last hundred lines of a single failing subtest. ;)

Tests which in the normal course of events log a thousand lines of output before failing are unlikely to be a *fruitful* thing to print to a user's interactive console. A valid point could be made about exporting that information to the console log of a buildbot, but then again, a valid point could be made that in such an event you really want structured results such as the logfile I mentioned, so...

Meson does need good defaults for manual interactive use. And my understanding is that's what the current design was based off of (though admittedly many such decisions occurred years before I became involved with the project, so I could be wrong here).

The option that was added feels awkwardly designed. It's neither one thing nor the other. There isn't much explanation in the PR that added it, for why it's designed the way it is...

https://github.com/mesonbuild/meson/pull/13285 in case you're interested.
