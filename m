From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 11:34:14 +0000
Message-ID: <485596.r3732326193@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#pullrequestreview-3732326193
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Probably we should update some of the references:
- nixos/tests/forgejo.nix
- https://wiki.nixos.org/wiki/Forgejo#Actions_Runner
- https://forgejo.org/docs/next/admin/actions/runner-installation/

Even with whitespaces hidden, the diff is a little too big in my opinion. Some things that could be split up:
- using lib.getExe
- introducing `${name}` and `${prettyName}`
- the main change that introduces genAttrs

I'm not sure if this is the go-to implementation, this still lives in `gitea-actions-runner.nix`, but on the other hand duplicating all the code would be worse.
