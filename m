From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Tue, 26 Aug 2025 16:15:06 +0000
Message-ID: <427145.c3224862348@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3224862348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the current `haskell-updates` shows in CI as
> Rebuild: linux 22958, darwin 16085

i.e. a rough estimate of 78k jobs.  Also, you cause this rebuild on master and additionally on staging-next, so on average the impact would be somewhat more.  The CI doesn't cover everything, e.g. NixOS tests, so I'm not sure there off the top of my head (IIRC shellcheck rebuilt many of them at some point; NixOS tests are surprisingly expensive for our Hydra).

EDIT: `staging*` tends to progress in about 25k jobs / day, roughly, less in the period when two stable NixOS versions are maintained.  (the average will probably be significantly different for this rebuild, though)
