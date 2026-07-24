From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.problems: move unsupported platform support to meta.problems
Date: Fri, 24 Jul 2026 13:24:55 +0000
Message-ID: <545234.c5070351500@nixpkgs.nixlore.dev>
In-Reply-To: <545234@nixpkgs.nixlore.dev>
References: <545234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234#issuecomment-5070351500
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Performance protector here - diff looks good on a readthrough. Once CI passes, I'm curious how much this will hurt our numbers. Hopefully not much, since we've already paid the toplevel cost of `any`.

Yeah, I think this might not hurt much, if at all. We've already done the exact same checks previously. It is just that the point in the eval when we do it has shifted. Also note that since there isn't a handler defined at all they currently aren't even failing eval in this PR. Likely meaning they are even cheaper *currently*. We've to enable them for it to carry a cost.

I'm also very much interested in keeping them cheap / making it cheaper to compute. I'll have to carve out some idea to measure the actual impact properly. Eval times are often very noisy in my experience. Perhaps *forced* thunk counts could be useful as a proxy metric.
