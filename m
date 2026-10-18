From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] girara,zathuraPkgs: cleanup and modernize
Date: Sun, 18 Oct 2026 12:01:10 +0000
Message-ID: <568046.c6249663993@nixpkgs.nixlore.dev>
In-Reply-To: <568046@nixpkgs.nixlore.dev>
References: <568046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568046#issuecomment-6249663993
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64-darwin (macOS 26.6.2) at 8af63e62, with `doCheck = true` as requested in #574439:

- **girara**: all tests pass (datastructures, template, utils-with-home: 3/3 OK). The `doCheck = !stdenv.hostPlatform.isDarwin` guard looks unnecessary.
- **zathura_core**: with only `doCheck = true`, evaluation ❌ fails because `tests-wayland` pulls in `weston` (Linux-only), and `tests-x11` needs `xvfb-run`. With both display test flags disabled and the Linux-only check inputs filtered out, **5/5 pass**.
