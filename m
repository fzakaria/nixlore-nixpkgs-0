From: "nil-vr" <nil-vr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] wayvr: 26.1.2 -> 26.2.1
Date: Sun, 08 Mar 2026 09:37:12 +0000
Message-ID: <489154.c4018732528@nixpkgs.nixlore.dev>
In-Reply-To: <489154@nixpkgs.nixlore.dev>
References: <489154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489154#issuecomment-4018732528
X-GitHub-Login: nil-vr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wayvr is currently broken on 25.11 when used with wivrn (I have not checked regular monado). wayvr 26.2.1 needs to be backported to account for a breaking change in monado that was [already backported](https://github.com/NixOS/nixpkgs/pull/490543). The [wayvr PR](https://github.com/wlx-team/wayvr/pull/430) doesn't have any explanation, but if you run wayvr 26.1.2 with wivrn 26.2.3, you get the behavior shown in the screenshot from the PR comments.

This is difficult to fix if the monado package hasn't also been backported. Using wayvr 26.2.1 or newer with the old monado will also result in behavior similar to the screenshot from the wayvr PR comments (meaning 26.2.1 should be 27.0.0 if they were using semver). monado would need to be updated, or the wivrn code would need to be reverted, or the wayvr patch would need to be redesigned to detect whether monado is broken and use the old code for compatibility. It would be great if wivrn was not getting backported, but I guess it has something to do with the wivrn client updates getting forced out via the headset's app store.
