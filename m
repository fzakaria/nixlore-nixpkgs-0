From: "whitestrake" <whitestrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: apply transformations to keys within resolved section
Date: Tue, 28 Jul 2026 12:26:43 +0000
Message-ID: <535649.c5104125051@nixpkgs.nixlore.dev>
In-Reply-To: <535649@nixpkgs.nixlore.dev>
References: <535649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535649#issuecomment-5104125051
X-GitHub-Login: whitestrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if I’m missing something obvious here, but wouldn’t `DNS` and `Domains` still be `[]` rather than `null`, and therefore survive the filter before becoming `""` through `concatStringsSep`?

Would the defaults/types also need to become nullable for this to work?

Edit: Ah, apologies, I may have misunderstood the intent. Is the idea that I would explicitly set `DNS = null` and `Domains = null`, with the filter then treating `null` as “omit this directive”, while `[]` retains its explicit reset semantics?
