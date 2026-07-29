From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 29 Jul 2026 08:35:57 +0000
Message-ID: <544393.c5115141702@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5115141702
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the upstream flake. If you're running it too, are you also getting a warning with the WSI layer?

I'm not using the flake, but I believe that's a false positive since upstream just [hardcodes layer paths](https://github.com/hgaiser/moonshine/blob/cf4194ee356487f5900c8247a1794c93343ed0ac/moonshine-core/src/healthcheck.rs#L964-L965) in the healthcheck. If you `cat /proc/<pid>/maps | grep libmoonshine` on an app running via moonshine, you should see the layer being loaded.
