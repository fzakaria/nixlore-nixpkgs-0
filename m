From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Mon, 02 Mar 2026 15:01:18 +0000
Message-ID: <487858.c3984926209@nixpkgs.nixlore.dev>
In-Reply-To: <487858@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#issuecomment-3984926209
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar just realised I'd pasted the output of the comment instead of the command itself 🤦.
> 
> Command was `nix build --print-out-paths --no-link .#linuxPackages.nvidiaPackages.dc_570.passthru.fabricmanager` and then I ran `/nix/store/.../bin/nv-fabricmanager --help`

OK so I investigated locally the issue with the build phases and these attributes, and here are my findings:

- The problematic phase that causes these to executables to not run properly is the fixup phase. A more elegant way to solve this issue is to explicitly set `dontFixup` with a proper comment above it.
- The 1st commit's message is confusing - it is not clear from reading it refers to the errors when running the executable (v.s just building it).
- P.S you can simply run `nix run -Lf. linuxPackages.nvidiaPackages.dc_535.passthru.fabricmanager -- --help`.

While I investigated this I found myself automatically performing the changes of this PR a bit more thoroughly, and thought of simply opening a superseding PR:

- https://github.com/NixOS/nixpkgs/pull/495862

I hope you don't mind. It'd be nice if you'd give your approval on it.
