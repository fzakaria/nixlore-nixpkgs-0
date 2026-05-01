From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencollada{,-blender}: drop
Date: Fri, 01 May 2026 13:07:04 +0000
Message-ID: <514283.c4359404650@nixpkgs.nixlore.dev>
In-Reply-To: <514283@nixpkgs.nixlore.dev>
References: <514283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514283#issuecomment-4359404650
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of vendored libs in the source with known vulnerabilities, see more discussion on the [Blender thread](https://devtalk.blender.org/t/moving-collada-i-o-to-legacy-status/34621/10). The Nixpkgs drv does build some of them from the vendored libs (e.g. zlib).

IMO a drop of a security-vulnerable pkg with only one in-tree consumer (that’s been approved by that consuming pkg’s maintainer) is probably fine, but I would defer to release managers (cc @yayayayaka @jopejoe1). Realistically, the alternative to dropping (besides just waiting) is to mark as vulnerable, but that’s nearly the same breakage.

There’s [some precedence for backporting drops](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+drop+in%3Atitle+label%3A%22backport+release-25.11%22+is%3Aclosed) as well, including two merged since the breaking change restriction started.
