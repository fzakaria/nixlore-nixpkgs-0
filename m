From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Sat, 13 Sep 2025 21:30:57 +0000
Message-ID: <440684.c3288867703@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#issuecomment-3288867703
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to find anything about it online but found nothing. Do any of you have any idea where the problem might be originating from? This must be something really specific to the compiling process and not to the project itself, at least as far as I can tell, since it's building everywhere except in Darwin sandboxed.
> 
> The logs that are alongside the nixpkgs-review, for my understanding, contain nothing useful to debug this situation.

The problem is that the tests are calling `mpv` to load an image and this isn't available during build/test with `sandbox = true`.

Hydra builds with the sandbox disabled so you're fine.
