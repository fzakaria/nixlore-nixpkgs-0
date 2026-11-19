From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] scantpaper: 3.0.11 -> 4.0.5
Date: Thu, 19 Nov 2026 01:44:38 +0000
Message-ID: <588469.c6997110682@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-6997110682
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @kpine! Very helpful. I cherry-picked some of your commits, and left some out. I also got out my scanner and confirmed that I can actually scan things with the current version of this PR.

Here was my thinking on the commits I kept/ignored:

## Cherry-picked

1. "scantpaper: add missing runtime dependencies: cherry picked, thank you!
2. "scantpaper: add python3Packages.pillow to dependencies": cherry picked, thank you! I also send a PR upstream to let them know about this: <https://github.com/carygravel/scantpaper/pull/106>
3. "scantpaper: install Appstream metainfo": cherry picked, thank you!
4. "scantpaper: 4.0.3 -> 4.0.4": cherry-picked, thank you!

## Skipped

4. "scantpaper: add documentation": This feels like an improvement, but not strictly necessary to do here (where I'm just trying to unbreak scantpaper). Could you send this in as a followup PR?
5. "scantpaper: improve test coverage by enabling DE locale tests": I love running all the tests, but this feels brittle to me (what if new tests with different requirements are added in the future?). I also am not losing any sleep over the missing tests for now. Instead I've requested that upstream give us a "no, I really *do* want to run all the tests" knob: <https://github.com/carygravel/scantpaper/issues/107>. Once we have that, we can enable it, and that will motivate us to add the missing locale.
6. "scantpaper: silence "Fontconfig error" during tests": I'm pretty ambivalent about this one. Skipped for a similar reason as above: nothing really motivates it. Perhaps a better approach would be to rework the `test_qbfox_fc_match_fallback` workaround I added to leverage this font dir. I'm not exploring this right now, but it feels like an opportunity for future improvement.
7. "scantpaper: fix translations": I don't feel comfortable enough that I fully understand this one, and it doesn't feel like a regression introduced by my PR. Could you send this as a followup PR?
9. "scantpaper: add fallback to adwaita icons if none are configured": Things worked on my machine without this PR, presumably because I have icons configured somehow. Seems like it might be valuable, but could you send this in in a followup PR?

For anyone considering merging this PR, I'd prefer not to squash my commits with @kpines, even though some of them probably make sense to squash, as I don't want it to look like my work was LLM-assisted. (I'm not opposed to others using LLMs, I just don't currently use them and don't want a squashed commit muddying that).
