From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restate: cargoHash produces different hashes on each build
Date: Fri, 29 May 2026 19:56:38 +0000
Message-ID: <525097.c4579370675@nixpkgs.nixlore.dev>
In-Reply-To: <525097@nixpkgs.nixlore.dev>
References: <525097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525097#issuecomment-4579370675
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#524430 only disabled maintenance for the main repo. Submodule clones still spawn background maintenance, which races with `rm -rf .git` and breaks hash determinism.

Workaround: `depsExtraArgs = { GIT_CONFIG_COUNT = "1"; GIT_CONFIG_KEY_0 = "maintenance.auto"; GIT_CONFIG_VALUE_0 = "false"; };` — this makes `cargoHash` stable again.

Closing #525262. The real fix belongs in `nix-prefetch-git`.
