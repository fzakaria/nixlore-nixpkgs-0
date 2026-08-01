From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.21.1 -> 0.22.0
Date: Sat, 01 Aug 2026 20:22:16 +0000
Message-ID: <547295.c5153255607@nixpkgs.nixlore.dev>
In-Reply-To: <547295@nixpkgs.nixlore.dev>
References: <547295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547295#issuecomment-5153255607
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What constitutes a breaking change or not is in practice largely left to the maintainers to interpret, and for leaf packages the stakes are generally not that high. 

Personally i agree with the principle of least surprise on stable: additions are fine, but changes and removals that force me to adapt my setup can be annoying and are preferably not backported. (security fixes trumps this IMO)

If you were to backport this bump and alias `supersonic-wayland` to `supersonic`, then there is that slight chance that someone relies on `"${pkgs.supersonic-wayland}/bin/supersonic-wayland"` instead of correctly using `lib.getExe supersonic-wayland`. Whether you consider this a _breaking change_ or not is up to you the maintainers.
