From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.75.1 -> 2.76.0
Date: Thu, 24 Jul 2025 07:43:43 +0000
Message-ID: <426374.c3112396412@nixpkgs.nixlore.dev>
In-Reply-To: <426374@nixpkgs.nixlore.dev>
References: <426374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426374#issuecomment-3112396412
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why the recent update requires this in when using CGO_ENABLED = 0?

It doesn't, GOTOOLCHAIN is set by default, I misunderstood what you were doing.

I think instead of what you were using you meant to do this:

`gh.overrideAttrs (o: { env = o.env // { CGO_ENABLED = 0; }; })`
