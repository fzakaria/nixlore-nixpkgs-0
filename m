From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: warn when command exits but stdout stays open
Date: Mon, 22 Dec 2025 10:49:15 +0000
Message-ID: <471141.c3681541383@nixpkgs.nixlore.dev>
In-Reply-To: <471141@nixpkgs.nixlore.dev>
References: <471141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471141#issuecomment-3681541383
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any prior discussion to this problem / how wide-spread that is?
I happen to work for a company nowadays that makes very heavy use of the test driver for a few projects and I think i've seen a bunch of the common pain-points now (e.g. https://github.com/NixOS/nixpkgs/issues/399245 and similar problems under heavy CI load), but this is a new one for me. Am I getting it right that this is not really a timing problem, but wrong use of how `machine.execute`?

Overall, I'd feel quite uneasy by adding a giant pile of bash(!) to handle process monitoring. I've seen bash being used for non-trivial tasks being quite a bunch of times and too often it bit back then. Isn't this something the backdoor itself should be able to do ideally rather than adding another layer on top in the "client"?

At the very least the behavior is documented in the manual: https://nixos.org/manual/nixos/stable/#ssec-machine-objects
