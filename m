From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Thu, 13 Nov 2025 11:26:35 +0000
Message-ID: <460970.c3527364897@nixpkgs.nixlore.dev>
In-Reply-To: <460970@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#issuecomment-3527364897
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This build could also be used to in emacs package generation since it greatly reduces the closure size and it shouldn't introduce any regressions in compilation.

Current packages include the natively compiled `*.eln` files, which I think provide great value to our users, by sparing them the need to locally compile them, which is a non-negligible effort if you are using a number of packages (say, Doom¹ or Spacemacs users) even in moderately powerful hardware.

Also, as @jian-lin pointed out, some packages depend on Emacs features being activated; [el-easydraw](https://github.com/misohena/el-easydraw) comes to mind, which is as graphics-dependent as it gets.

For these two reasons, I think using this stripped-down version of Emacs as a general builder for nixpkgs is a non-starter.

On the other hand, something like [purcell/setup-emacs](https://github.com/purcell/setup-emacs) might benefit from having a lighter-weight target to deploy. There seems to be near 2.4k [uses](https://github.com/search?q=purcell%2Fsetup-emacs+++path%3A.github%2Fworkflows%2F*.yml&type=codeof) of this GitHub Action. (For a time I used it myself, the use case being to render my org+hugo based blog on a GitHub Actions pipeline, in a time where the then-current Ubuntu base image had an outdated Emacs package available).

If @purcell is up to it, I’d love to hear his thoughts on this, especially how impactful for the CI case would be the trade-off of a smaller closure size vs. the unavailability of native-compilation and other features. 

I for one appreciate your enthusiasm, @normalcea. Thanks for bringing this notion to the table.

¹: Guilty as charged.
