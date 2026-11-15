From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: disable recursive lookups for DNS01 propagation check
Date: Sun, 15 Nov 2026 19:45:31 +0000
Message-ID: <588219.c6900221974@nixpkgs.nixlore.dev>
In-Reply-To: <588219@nixpkgs.nixlore.dev>
References: <588219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588219#issuecomment-6900221974
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always operate under the assumption that people only care about their certificates on a need-to-know basis. As such, whenever we make a breaking change we should always provide a straightforward suggestion on what the user must do.

In this case, I think it's important that the release note also mentions something along the lines of. `If you previously set security.acme.dnsPropagationCheck to false to solve propagation check failures, you may not need to set any option anymore but testing is advised.`. Similarly in the removed option detail, I think you need to explain what needs to be reevaluated to some extent, like `<current content, but note the defaults>. Evaluate whether authoritative DNS must be disabled.`. I feel simply telling them that the option is split is going to leave people searching for this PR for an answer as to why.
