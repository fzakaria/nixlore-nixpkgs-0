From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver: doesn't start
Date: Mon, 05 Jan 2026 18:24:19 +0000
Message-ID: <477209.c3711603826@nixpkgs.nixlore.dev>
In-Reply-To: <477209@nixpkgs.nixlore.dev>
References: <477209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477209#issuecomment-3711603826
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be perl 5.42, or the newer DBD::SQLite, but it is indeed broken. Reproduced in nixos tests `nix-build -A slimserver.tests`. 

I'm not sure the right path forward at this point, since the sqlite module seems to need a compiled loadable object. That may not even fix it.

I'd suggest using the slimserver from the stable release for now.
