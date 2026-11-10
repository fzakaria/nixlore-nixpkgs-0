From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runners: unset BindPaths
Date: Tue, 10 Nov 2026 23:15:45 +0000
Message-ID: <563297.c6781940410@nixpkgs.nixlore.dev>
In-Reply-To: <563297@nixpkgs.nixlore.dev>
References: <563297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563297#issuecomment-6781940410
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading that changelog alone I have no clue what the implications would be on my setup.

Considering

https://github.com/NixOS/nixpkgs/blob/f4a03c008967841f2a0b3cb7c436fc6fc31671f6/nixos/modules/services/continuous-integration/github-runner/service.nix#L88-L100

and 

https://github.com/NixOS/nixpkgs/blob/f4a03c008967841f2a0b3cb7c436fc6fc31671f6/nixos/modules/services/continuous-integration/github-runner/service.nix#L458

could conditioning the `BindPath` on there not being a systemd prefix (i.e. `%S`) in `workDir` be a decent idea? 
EDIT: these systemd dirs have implicit binds: https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=
