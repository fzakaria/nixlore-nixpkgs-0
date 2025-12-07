From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: droidcam-obs: plugin doesn't load because of libvacodec version too high
Date: Sun, 07 Dec 2025 22:47:31 +0000
Message-ID: <468755.c3623668865@nixpkgs.nixlore.dev>
In-Reply-To: <468755@nixpkgs.nixlore.dev>
References: <468755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468755#issuecomment-3623668865
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a couple suggestions (in no particular order):

1) Poke upstream and let them know about the problem
2) Patch out the conflict (if its possible somehow)
3) Local override in the derivation

Ideally carrying a local override should be avoided, since it's easy to forget about, but in this case there may not really be an option. If you do go down this route, I guess just tack a "TODO: remove when ... happens" so that it doesn't stick around for too long.

If there's multiple apps that break from having too new of libvacodec, maybe we could re-introduce the old derivation for migration purposes, keeping both old and new versions together.
