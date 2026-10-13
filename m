From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Tue, 13 Oct 2026 20:42:42 +0000
Message-ID: <573155.c6154802140@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6154802140
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see two issues with this (in the eggDerivation.nix file). The first is that users now cannot override `postInstall` with some of their own files because the install phase currently is a symlink and that results in an error. The second is just human readability. We first have to visually parse that there is a no-check derivation and then comes the actual ending/user-facing derivation. The no-check derivation (which does the building work) is now one layer beneath. The former is more important than the latter human-readability problem.

I have drafted something out here: https://github.com/nagy/nixpkgs/commit/4434b81f229cb5ad21eee06ad20e750aac2ac913 

Do you understand what my attempt is there? There we have the same derivation declaration but modify it (and the buildInputs and nativeBuildInputs) based on whether or not the checkphase is even enabled. This way the user always gets the actual derivation as the final product just like he knows from all other stdenv derivations in the tree.

I have not really tested this but if we could move more towards this direction (does not need to be exactly the same) then that would be really great.
