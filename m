From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uv: init
Date: Sat, 02 Aug 2025 02:14:08 +0000
Message-ID: <429813.c3146130632@nixpkgs.nixlore.dev>
In-Reply-To: <429813@nixpkgs.nixlore.dev>
References: <429813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429813#issuecomment-3146130632
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, thanks for the reply.

> Ideally there should be One Good Way to build a project, and to have everyone stick to it; This way, such changes ({ editable = "." } changing to { virtual = "." }) won't happen.

This is what I meant from the beginning.  If one person who's working on the project on NixOS has `programs.nix-ld.enable = true` on the system, `source` in `uv.lock` will stay as `({ editable = "." }`, because `uv` is managing the Python version locally, and this would also be compatible with others who are working on the same project on a non-NixOS system.

Setting `UV_PYTHON` is viable, however, the entire project has to agree upon having it set, otherwise `source` in `uv.lock` is going to keep changing.  Suppose I'm on NixOS and I come across a random Python project on GitHub that uses `uv` but doesn't use any Nix tools to manage the dev environment and doesn't have `UV_PYTHON` set, the only non-destructive way of working on that project is to enable `nix-ld` on my system.

That's my opinion on how to do it, but it's up to the maintainers to decide.  Although, I do think we should point the users to [this FAQ](https://nix.dev/guides/faq#how-to-run-non-nix-executables) in the `longDescription` of `uv`.
