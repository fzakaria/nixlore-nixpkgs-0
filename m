From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: set pname and version
Date: Thu, 02 Oct 2025 23:25:13 +0000
Message-ID: <448051.r3296850136@nixpkgs.nixlore.dev>
In-Reply-To: <448051@nixpkgs.nixlore.dev>
References: <448051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448051#pullrequestreview-3296850136
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also wondering why it has a granular `inherit` from `meta` instead of just `inherit (prismlauncher') meta`.

Inheriting all of meta includes attributes like `meta.pos`, which will not be accurate to the current derivation (as usually they're generated automatically) and break expected functionality like `:e` in `nix repl` and `nix edit`
