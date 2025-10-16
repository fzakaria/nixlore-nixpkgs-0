From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use default python3 for kluctl
Date: Thu, 16 Oct 2025 11:18:35 +0000
Message-ID: <452519.c3410377261@nixpkgs.nixlore.dev>
In-Reply-To: <452519@nixpkgs.nixlore.dev>
References: <452519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452519#issuecomment-3410377261
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering the culture we(Nix) has of holding things slightly wrong I believe it makes sense to use the default Python until it becomes a problem 😄

I'm not quite sure I understand this. If we're already holding it correctly why hold it wrong?
Python 3.10 is not yet EOL and will continue to receive security patches well into 2026. I would also assume that kluctl would upgrade to a later version before it goes EOL, which we could then again pin.

kluctl is tested against Python 3.10, and our Nix module does no testing of the Python component at all. Furthermore, as far as I understand kluctl you don't get much access to Python internals that would allow you to benefit from newer Python versions, though I could be wrong here.
Python 3.10 is also the version kluctl ships with on all other platforms, and I wouldn't want to risk slight differences in behaviour creating an additional maintenance burden for kluctl contributors.

What are the advantages of merging this, and are they worth potential random breakage in the future?
