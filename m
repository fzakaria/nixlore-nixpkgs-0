From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshmc: init at 7.0.1
Date: Mon, 13 Apr 2026 18:24:03 +0000
Message-ID: <509620.c4238674198@nixpkgs.nixlore.dev>
In-Reply-To: <509620@nixpkgs.nixlore.dev>
References: <509620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509620#issuecomment-4238674198
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that you mention that, you've indeed written a couple _very_ similar PRs already. https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Ayongdo-hyun
> 
> I suggest you try to do something else in nixpkgs first, since I don't think this is going to be accepted by any committer at this point. I commend your persistence, but I think the decision has already been made not to merge your package until the fork constitutes an actual technical difference from multimc/polymc/prismlauncher...

To clarify the point about "lack of technical differences": There are concrete differences I can point out, and this isn't just at the brand level.

The full comparison is here, but GitHub reports it's currently too large to view directly:
https://github.com/Project-Tick/Project-Tick/compare/63d4486855723290ebbd4b71632f6e54670e07c6...fad6a1066616b69d7f5fef01178efdf014c59537

Yes, I did some formatting, but I want to clarify that it's accurate to the most recent commits. Also, if you look at the commit history and differences in that compare link, you'll see that I'm using my own original implementations.

Here are a few examples related to packaging/compilation:

* After the repository was moved, MeshMC continued with its own active commit history under `meshmc/`, rather than being a dead copy/import.

* Commit `070054f` removes the `libnbtplusplus` submodule and updates both CMake and Nix references accordingly.

* Commit `26f4617` removes the `libnbtplusplus` dependency and the `postUnpack` symbolic link step from `meshmc/nix/unwrapped.nix`.

* Commit `210e3d4` updates the `launcher/updater/UpdateChecker.cpp` file and its tests; this is application behavior/test maintenance work, not just a cosmetic renaming.

Therefore, the current situation is not "no technical difference"; A more precise objection would be "there aren't enough differences yet for nixpkgs," which is a different claim.

If the concern is specifically about the acceptability threshold, I would appreciate it if this were framed as a concrete packaging policy or maturity requirement, rather than a lack of technical differences. If you still find my arguments problematic, I would gladly invite you to Project Tick's main repository.

Thanks,
