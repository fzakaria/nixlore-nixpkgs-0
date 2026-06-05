From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 4.3.0 -> 4.3.1
Date: Fri, 05 Jun 2026 09:52:27 +0000
Message-ID: <523395.c4630260225@nixpkgs.nixlore.dev>
In-Reply-To: <523395@nixpkgs.nixlore.dev>
References: <523395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523395#issuecomment-4630260225
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change added and confirmed that that test is now skipped.

> a Threadripper that I do many parallel builds with high per-build thread counts on, and the [IO device pressure](https://docs.kernel.org/accounting/psi.html) onto the single disk that covers my entire Nix store can get pretty bad at times

Ahh, that makes sense now. :) 

> also happened to require a from-source build of Qt on my end

I get this too occasionally. I always base my branch from current main, and boy does that Qt build take a long time.
 (I have a 9950X doing these builds, not as killer as your threadripper, but still) I've had to do Qt builds from source in the past, so I'm always happy to have one of these chips when doing that work. :)
 
 > end-users may choose to apply arbitrary patches to these packages that could affect internal logic
 
 Valid point
 
 > More tests is rarely a bad thing
 
 Agreed. :) I'll still look at move any timing-sensitive tests into their own space to avoid this kind of thing in the future. The core CC engine handles various device & driver timing issues, fallbacks, failsafes, etc, so tests in this regard are somewhat unavoidable.
