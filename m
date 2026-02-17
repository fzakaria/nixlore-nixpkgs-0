From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Tue, 17 Feb 2026 22:44:13 +0000
Message-ID: <491267.c3917461573@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3917461573
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for checking and fixing that. OK, then it seems to me that if we're not able to do a fully clean build from source, there's less of a reason for this PR since we aren't able to remove `unfree` (and removing that would have been a tangible usability improvement for nixpkgs consumers). The PR changes don't hurt though, so I'm not opposed.

The `unfree` tag only applies to the AniDB module plugin, which is one DLL out of the whole package. Everything else, the app, the native hashing library, BXmlLib, MediaInfo, is now built from source under MIT. Before this PR, *everything* was `unfree` and `binaryBytecode`. So while we can't drop `unfree` entirely, the blast radius is much smaller.

> I see that your latest changes involve some patching to the module loading mechanism to make the latest version of avdump3 compatible with the older DLL from the binary distribution of the older build 8293. Wouldn't it be better to simply wait for a new binary distribution to be published containing a compatible DLL? Is there a reason we need to uptake build 9005 before it's been officially released? (I see from [the GitHub releases page](https://github.com/DvdKhl/AVDump3/releases) that all the builds after 8293 are marked as "Pre-release".)

On waiting for an official release: B8293 is from December 2021 and targets .NET 6, which is EOL and marked insecure in nixpkgs. The current package is broken because `dotnet-runtime` points to .NET 8 (and soon .NET 10), but the app needs .NET 6. So the status quo doesn't actually work without `NIXPKGS_ALLOW_INSECURE=1`. That's what originally motivated this PR.

The upstream dev does seem active (five releases in November 2025), but everything since B8293 has been tagged as prerelease on GitHub. There's no indication of when a stable release with a new AniDB module might happen, and the anidb CDN hasn't been updated in over four years.

I could simplify this by dropping the compat shim and the AniDB module entirely, which would make the package cleanly MIT/`fromSource`, but that would lose AniDB upload functionality. The shim approach preserves it. Up to you which way you'd prefer.
