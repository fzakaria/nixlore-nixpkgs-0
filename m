From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Thu, 30 Oct 2025 17:17:04 +0000
Message-ID: <456547.c3469127470@nixpkgs.nixlore.dev>
In-Reply-To: <456547@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#issuecomment-3469127470
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, split up the changes into multiple commits as requested by @doronbehar.

Full disclosure, I am losing interest in this PR. If there's a subset of this that we can merge quickly that will fix the tests on Darwin, I would prefer to get those merged and split the rest into a separate PR.

Here is the overlay I'm running locally, which is good enough for me:

```nix
gst-python = pyPrev.gst-python.overrideAttrs (prev: {
  installCheckPhase = "";
});
```
