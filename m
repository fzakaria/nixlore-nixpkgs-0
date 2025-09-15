From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homepage-dashboard: add unixtools.ping to PATH
Date: Mon, 15 Sep 2025 08:29:13 +0000
Message-ID: <442572.c3291017423@nixpkgs.nixlore.dev>
In-Reply-To: <442572@nixpkgs.nixlore.dev>
References: <442572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442572#issuecomment-3291017423
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this approach works, I wonder if it might be better to adjust the wrapper of the binary so that users of the package *without* the module also benefit from the fix?

The binary used to launch homepage is already wrapped, so  prefixing the path with the binary path of `ping` should be easy enough: https://github.com/NixOS/nixpkgs/blob/8fd2809843014376f8684cd5934673463039c399/pkgs/by-name/ho/homepage-dashboard/package.nix#L92

Something like: `--set PATH ${lib.makeBinPath [ unixtools.ping ]}`, but would need testing to be sure.
