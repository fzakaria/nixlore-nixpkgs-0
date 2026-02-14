From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Systemd componentization
Date: Sat, 14 Feb 2026 17:24:07 +0000
Message-ID: <490412.c3902205111@nixpkgs.nixlore.dev>
In-Reply-To: <490412@nixpkgs.nixlore.dev>
References: <490412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490412#issuecomment-3902205111
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking until this! I share the desire for a modular, componentized systemd build.

I think that in light of the discussion that led to https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3897552493, though, this PR will be moving us in the wrong direction for the interface for downstream consumers: due to consequences of unfortunate upstream decisions, there soon won't be any single canonical `pkgs.systemd` to pull library outputs from, and `systemdLibs` will become canonical; they will necessarily have different build inputs. Nothing should be depending on the final `linuxPackages_*.systemd` just to pick up libraries. @ElvishJerricco told me he plans to start work on this today.

Avoiding duplicate library builds as in  https://github.com/NixOS/nixpkgs/pull/490412/changes/7c8d16e69562c80435491836ef1a7500e260b140 would definitely be nice in light of that, especially if we want to split up `libudev` and `libsystemd` to avoid the portability issues and leaky dependencies that conflation presently causes. I'm not sure it's worth patching generated build files for though, given the general maintenance direction in https://github.com/NixOS/nixpkgs/pull/488508. We should also try to avoid breaking non-NixOS consumers of our systemd packaging. @arianvp mentioned that upstream have landed changes to make building `libsystemd` by itself easier; maybe we can make use of those? (Additionally, I believe there are some subtleties around faking an output like this to ensure the output selection functions do the right thing.)

FWIW, we wouldn't need a split output for `systemd-timesyncd` to stop using it by default - we can just stop opting in to enabling the upstream service definition out of the box, and enable an alternative in its place. Saving the size of one binary probably isn't worth it by itself; I don't think it's the only thing in the package we don't use by default, and there are bigger sources of NixOS closure bloat. Having every component as a true separate build would be great, simplifying our bootstrapping and mitigating the effects of awkward build closure issues like we're seeing with the BPF stuff, but it'll only be sustainable if we can get the upstream build system to support it.
