From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: 0.82 -> 0.84
Date: Fri, 17 Jul 2026 09:21:31 +0000
Message-ID: <542717.c5001358099@nixpkgs.nixlore.dev>
In-Reply-To: <542717@nixpkgs.nixlore.dev>
References: <542717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542717#issuecomment-5001358099
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor @prusnak can we do something about openocd? It's been blocking jimtcl updates for a while

I went through openocd git history and there are couple of small fixes which fix compatibility with 0.83 (which is currently being used as a submodule in openocd master). I expect there will be couple of other small fixes needed for 0.84 too (and they are not in upstream yet because openocd upstream have not updated to 0.84 yet).

~Since openocd is the ONLY consumer of jimtcl in the nixpkgs tree, I think keeping jimtcl at 0.82 is fine.~

~If you need 0.84 for your out-of-tree project - it is trivial to override the package using the patch from this PR.~

~Not sure what is the policy for having library package in nixpkgs with no consumers, but if that is OK, you might want to create a PR that adds jimtcl_0_84 which overrides the jimtcl package (kept at 0.82).~

I created PR which supersedes this PR and also patches openocd to use jimtcl 0.82 - https://github.com/NixOS/nixpkgs/pull/542884
