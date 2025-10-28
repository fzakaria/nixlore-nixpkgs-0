From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: fix build for Qt 6.10
Date: Tue, 28 Oct 2025 20:47:42 +0000
Message-ID: <456023.c3458425061@nixpkgs.nixlore.dev>
In-Reply-To: <456023@nixpkgs.nixlore.dev>
References: <456023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456023#issuecomment-3458425061
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for addressing the build issue; the changes look good to me. While running nixpkgs-review, the build initially failed with a 503 error when fetching the patch. The URL appears to be protected by [Anubis](https://github.com/TecharoHQ/anubis). After I opened the patch URL in my browser and passed the Anubis verification, the build completed successfully (likely because my IP was then whitelisted).

Yeah, I've noticed the Anubis screen when first (then manually) accessing the website, too. As I wasn't aware Anubis whitelists IPs, I thought it was fine anyway when e9560c0661aa8d635ced15d30cfda3b13bfc41ed successfully built locally for me. I probably naïvely thought that might be due to different user-agent values, and then didn't quite realize yet that that would defeat Anubis' purpose, as crappy AI scrapers of course can't reliably be blocked by relying on user-agent strings.

> This could potentially cause build failures on Hydra as well, since it might not have access to the protected patch URL.

So, back to vendoring the patch, then, or are there any better options?

If back to vendoring, is 4ea4f4a28cf453f11d50d04dcdde05518baa3664 good, or should the patch source also be credited in-tree rather than just in the commit message?
