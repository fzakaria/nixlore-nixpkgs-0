From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: built binaries are not PIEs
Date: Tue, 03 Nov 2026 01:48:10 +0000
Message-ID: <582185.c6593292166@nixpkgs.nixlore.dev>
In-Reply-To: <582185@nixpkgs.nixlore.dev>
References: <582185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582185#issuecomment-6593292166
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it a little, I think the original attempt's approach of trying to patch Go to do it isn't the best route. I think that we generally should be trusting of Go's upstream defaults, and that they will make the most sense for imperative users of the toolchain. Patching the source like that will surely also be a nightmare in terms of edge-cases from users who expect the defaults to be normal, as was discovered, and the only solution would be yet more patches.

Instead, I think that `buildGoModule` would be the better layer: we can add the PIE flags (potentially as discussed above, potentially in another form), determine at eval-time if incompatible flags are specified by the user and disable it, and be incremental and cautious about extending it. That would also ensure that all Go packages in Nixpkgs get PIE by default, as well as out-of-tree `buildGoModule` users (who already generally expect us to apply certain sensible behaviors behind-the-scenes), while leaving those who use Nixpkgs Go in e.g. scripts or during development while debugging with incompatible flags to use whatever they need without running into problems.

I think the best place to start would be with `CGO_ENABLED=1` packages that don't have `-race` in the `ldflags`. We perhaps don't even need the external linking flags in these cases; the main thing that that's required for is when we still need the output to be statically linked/loaded, which isn't an expected behavior in this case. In any case, I'll look into putting a patch together and testing after the current round of Go/`buildGoModule` PRs are done.

(Separately but relatedly, perhaps we shouldn't document `CGO_ENABLED=0` as always meaning a statically linked/loaded output, and instead point users at `pkgsStatic` if they need that. But that needs it's whole own discussion.)
