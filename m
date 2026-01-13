From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Pin to GCC 14
Date: Tue, 13 Jan 2026 13:32:23 +0000
Message-ID: <479108.c3744367945@nixpkgs.nixlore.dev>
In-Reply-To: <479108@nixpkgs.nixlore.dev>
References: <479108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479108#issuecomment-3744367945
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get the list of packages that this would break first? (I know I have at least one package that depends on qt5.qtwebengine on my systems -- I'm not happy about it, but I'd be even less happy if I cannot use the software at all.)

It's in the rebuild report of this PR. I spot checked a few things and about half of them had solutions (just a binding that can be moved to Qt 6 or have WebEngine support dropped from, upstream rewrote on Rust/Tauri years ago but we're shipping a version from 2023) with the other half clearly never going to be fixed (notice in the upstream repo that it's not being maintained, or being replaced upstream with a rewrite). Arch also dropped it already. We can't keep this building forever and it's unlikely the things that can still be moved off it will do so spontaneously at this point since they don't have enough Nixpkgs maintenance to have done it in response to the `knownVulnerabilities`.
