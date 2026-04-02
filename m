From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sway: Added xdg package to sway module
Date: Thu, 02 Apr 2026 07:59:57 +0000
Message-ID: <505372.r4048985256@nixpkgs.nixlore.dev>
In-Reply-To: <505372@nixpkgs.nixlore.dev>
References: <505372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505372#pullrequestreview-4048985256
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this should be applied.

The gtk portal isn't actually required for running sway by itself, and not even the default wlr portal is installed by default; adding any portals without explicit user configuration results in portal conflicts, especially as multiple modules doing so are enabled.

It's impossible to remove the portal from that list as well, without a `lib.mkForce`, which is confusing as it will override other configuration in unexpected ways.

*At best* we should add an option that enables adding the portal, which should be false by default, but I'd much rather this just be documented somewhere.
