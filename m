From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: Add config.derivationMeta
Date: Fri, 16 Jan 2026 12:13:56 +0000
Message-ID: <466932.c3759767443@nixpkgs.nixlore.dev>
In-Reply-To: <466932@nixpkgs.nixlore.dev>
References: <466932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466932#issuecomment-3759767443
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while this is cool work, I'm not entirely convinced the pros and cons weigh up: if I understand correctly, the advantage of this approach over #420575 is that it avoids (mass) rebuilds when only the (exposed) metadata for a package is changed. While that's attractive, requiring a whole new nix feature for it seems rather heavy: it adds complexity to nix, and would likely require a substantial testing/stabilization process before it could be enabled by default in nixpkgs.

I wonder if it wouldn't make more sense to do something along the lines of #420575 , and in parallel focus on content-addressed derivations for reducing rebuilds? that will _also_ take a long time to stabilize, but it will reduce _mass_ rebuilds not only for metadata changes but for a much wider range of 'irrelevant' changes.

In any case, either this approach or renewed activity on ca-derivations could be great, but perhaps we shouldn't allow it to block #420575 ?
