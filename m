From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel: fix clang builds
Date: Tue, 07 Oct 2025 14:51:07 +0000
Message-ID: <449516.c3377269095@nixpkgs.nixlore.dev>
In-Reply-To: <449516@nixpkgs.nixlore.dev>
References: <449516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449516#issuecomment-3377269095
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think the actual bug is that in generic.nix the makeFlags are not parsed by make for some weird reasons. This then results in cc being the buildPackages.stdenv.cc used in depBuildBuild. This then results in a config that is generated for gcc even if later clang is used. How this works with the oldconfig in configurePhase in the (new) build.nix is a mystery to me.

Nevermind argument calls in my new code fucked up. but still some duplicated code that is really hard to debug currently
