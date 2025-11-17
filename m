From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs: fails with "chmod: [script]: new permissions are [...], not [...]"
Date: Mon, 17 Nov 2025 03:33:54 +0000
Message-ID: <462298.c3539817347@nixpkgs.nixlore.dev>
In-Reply-To: <462298@nixpkgs.nixlore.dev>
References: <462298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462298#issuecomment-3539817347
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd say a, not u, so that all the permissions are coherent. (u might work, but a still seems safer.)
> 
> but `chmod a-w` doesn't undo `chmod a+w`! we aren't trying to permanently change the perms at all here

Eh it doesn't matter much since everything is 555 or 444 once it hits the nix store anyway. Making it writable is just so the fixup phase works.

The other bug you identified is even subtler and likely never produced an issue, hence went unnoticed. I would not expend too much energy on testing this loop tbh.
