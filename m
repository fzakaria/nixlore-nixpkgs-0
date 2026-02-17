From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Tue, 17 Feb 2026 21:22:32 +0000
Message-ID: <491267.c3917153605@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3917153605
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. I checked and the `AVD3AniDBModule.dll` was only ever distributed through the anidb CDN zip. It's not in any GitHub release (including B9005) and not in the source repo. So the GitHub binary releases already dropped it before this PR.

That said, it *was* in the old nixpkgs package since that pulled from the anidb CDN, so this would be a regression. I'll fetch the module DLL separately and drop it into the app directory so the runtime plugin loader picks it up. That one DLL will bring back `unfree` and `binaryBytecode` in `sourceProvenance`, but everything else stays source-built.

Also happy to add myself as a maintainer.
