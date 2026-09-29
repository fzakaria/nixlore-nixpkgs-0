From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf: 2.14.3 -> 3.1.0
Date: Tue, 29 Sep 2026 17:28:13 +0000
Message-ID: <568090.c5895272928@nixpkgs.nixlore.dev>
In-Reply-To: <568090@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090#issuecomment-5895272928
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking. The default server still includes built-in login, which upstream licenses under its restricted license, so Nixpkgs correctly requires `allowUnfree` for `stirling-pdf`. I tested the review with `--extra-nixpkgs-config '{ allowUnfree = true; }'`.

I added `stirling-pdf-free` as a separate MIT-only package. Its fetched source excludes the restricted directories, and it builds without `allowUnfree`. I kept the existing default to avoid silently removing login for current users, as discussed in #515792 and #525735. The NixOS service also keeps its login-enabled default. Does this split address your concern?

This reply was drafted with Codex (GPT-6) and reviewed by me.
