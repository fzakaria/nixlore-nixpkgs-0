From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 02 Nov 2026 09:22:22 +0000
Message-ID: <565635.rc4440672896@nixpkgs.nixlore.dev>
In-Reply-To: <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4440672896
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix

I'm kinda hesitant to risk making a blocker, but should this still be gated by build != target? The docs say that this variable "controls the default behavior of the linker's -linkmode option", which would be a runtime concern. But I also fail to understand what setting this variable is supposed to do according to the comment? In my quick testing it seems like the correct interpreter gets used, even when testing with 25.05, before that environment variable was added.

#442965 originally added it, apparently in the pursuit of having Go produce PIEs. That PR also added some tests, which have been refactored in the time since (#458867), but still seem to test more or less the same thing and pass. It was then partially reverted in #461615.

On current master the cross-compiled binaries made by Go seem to not be PIEs, so changing this is seemingly at least not a regression. Therefore I'm not sure if this variable is even relevant anymore, at least for that purpose? In any case, since nothing is breaking, I'm very tempted to just leave it. I just figured I should post this for completeness.

cc @LunNova who originally added this and perhaps understands better.

Edit: I guess maybe the point was to get non-CGo binaries to always be PIE? Given non-CGo defaults to being done with the internal linker and with PIE disabled (see [this file](https://go.dev/src/internal/platform/supported.go)). So, the idea would be to force that case to instead use the external linker, which would then correctly make it PIE. But I don't understand why a patch would be necessary in that case/why it isn't working on master right now, and I double don't understand why that would be restricted only to when we're cross-compiling.
