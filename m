From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Tue, 01 Sep 2026 06:02:20 +0000
Message-ID: <544808.c5489615659@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5489615659
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@supermarin @iedame @Sigmanificient I'm sorry, but I can't tell if this is just meta-commentary or if someone is saying I violated the AI policy. If so, please let me know where and/or how. I read the policy thoroughly _before_ I started working on this problem specifically because I wanted to ensure it was permitted and that my changes were compliant. I take this stuff pretty seriously. To the best of my knowledge, I followed the policy.

As for ongoing maintenance, I don't mind continuing to help. This derivation being broken is a headache for me so I'm currently maintaining my own fork anyway. I believe the changes in [my PR](#550556) simplify the derivation, which should ease maintenance going forward. When I opened that PR, the shape of this PR was substantially different. Looking at the file diffs now, the two PRs are nearly identical, modulo the crash mitigation. If this PR pulls that change in, I guess there's no real point in me keeping my PR open.

As for the confusing history, I initially worked on this issue because the derivation ceased working and there were no open PRs to resolve it. When my work was ready, I opened #547974, and didn't think to check if anyone else had opened a PR between the time I decided to start working on this and when I felt the PR was ready. After I opened that PR, I realized @nekowinston had opened this PR, so I closed mine and [left a detailed comment](https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5150127230) about what I had discovered. Given how different our two solutions looked, I figured I'd defer to the package maintainer.

About a week after I closed that PR [I was asked](https://github.com/NixOS/nixpkgs/pull/547974#issuecomment-5205845831) to open a new PR with my original solution, which became #550556. In the interim, I discovered that my original PR made image loading suboptimal¹, which I [noted here](https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5227595162), and I integrated a fix for that problem in the new PR.

I haven't heard anything from @nekowinston on either of my two PRs or this one, so I don't know if they independently came up with the same set of changes. And to be clear, I'm not making a claim that they integrated changes from either of my PRs. But, given the discussion around my LLM usage, I think that's something that needs to be clarified. If they were influenced by either of my PRs, then I'd think the LLM attribution should carry through as well.

¹ -- My first PR prevented an image processing library from loading. Fastmail Desktop includes a JS-based fallback implementation if the native library can't be loaded. So, the issue wasn't immediately obvious as emails render correctly. I recognized the problem when looking at the console output when invoking `nix run`.
