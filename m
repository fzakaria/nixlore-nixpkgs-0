From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openroad: 26Q2 -> 26Q3
Date: Tue, 18 Aug 2026 08:36:00 +0000
Message-ID: <551828.c5325702935@nixpkgs.nixlore.dev>
In-Reply-To: <551828@nixpkgs.nixlore.dev>
References: <551828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551828#issuecomment-5325702935
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a dependency on or-tools. After this is fixed it works, or quoting Claude: 

> You're right — or-tools is currently marked broken on master (fix is in #551898, not merged yet), so this PR isn't buildable by CI or a plain `nix build` right now without an override. That's backwards sequencing on my part.
> 
> Verified locally: merging #551898 into this branch, `nix build .#openroad` succeeds with no override at all (`or-tools.meta.broken` evaluates to `false`, full build + test suite passes, `openroad -version` reports 26Q3). Once #551898 lands, this builds normally for everyone, no workaround needed.
> 

Would this be acceptable, @GaetanLepage?
