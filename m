From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: withSysupdate does not build systemd-pull, so systemd-sysupdate fails
Date: Fri, 07 Nov 2025 21:14:08 +0000
Message-ID: <459020.c3504998269@nixpkgs.nixlore.dev>
In-Reply-To: <459020@nixpkgs.nixlore.dev>
References: <459020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459020#issuecomment-3504998269
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps? It’s easy to work around in nixpkgs though.

Maybe, but its also a question of long-term maintainability.
It's not nixpkgs' job of keeping track of all valid permutations of enabled features in a package, and how this changes over time.

If you can select a combination of features in the build system that causes the software to behave wrongly, that's something where the build system should loudly fail, or enable required transitive features. So please open a bug upstream.

If the upstream decision is to /fail/ the build, we can add an assertion to fail at eval time, improving nixpkgs' UX. But right now it's unsure how we should behave.
