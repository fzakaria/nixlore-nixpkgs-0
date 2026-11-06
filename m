From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_9.vmr: fix aarch64-linux build issue
Date: Fri, 06 Nov 2026 19:03:26 +0000
Message-ID: <583766.c6693041569@nixpkgs.nixlore.dev>
In-Reply-To: <583766@nixpkgs.nixlore.dev>
References: <583766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583766#issuecomment-6693041569
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood Sorry for the confusion!
Indeed, the build itself seems to succeed now even though the build page for the leaf package (pablodraw) still shows the build failure: https://hydra.nixos.org/build/352026291
Unfortunately there doesn't seem to be a way to display the previous failing build log.

The error I observed seemed to be related to this NuGet bug: https://github.com/NuGet/Home/issues/15094
The resulting PR is where I pulled the patch from.

I think what happened is that the build failure is due to some kind of flakiness that results in the buggy code path only being hit in some builds. The bug occurred in the initial Hydra build, but was not hit when the build was restarted.

Anyways, if it builds fine now then I'd say let's just observe and see if this issue occurs again.
