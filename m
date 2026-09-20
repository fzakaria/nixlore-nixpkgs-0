From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/command-not-found: crashes with missing programs.sqlite on flake-based setups
Date: Sun, 20 Sep 2026 22:12:24 +0000
Message-ID: <564286.c5753045673@nixpkgs.nixlore.dev>
In-Reply-To: <564286@nixpkgs.nixlore.dev>
References: <564286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564286#issuecomment-5753045673
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that if you aren't doing something special with command-not-found (like setting `programs.command-not-found.dbPath` explicitly), there's no longer any reason to manually enable *or* disable it (unless you don't want it for reasons not related to this issue, in which case disabling it makes sense). The default value of `programs.command-not-found.enable` was changed relatively recently in https://github.com/NixOS/nixpkgs/pull/489532, to an expression that tests if the path value exists. So while that isn't a proper fix to the underlying issue, users looking for a robust workaround should probably just remove `programs.command-not-found.enable` from their configs and trust that going forward, if they use a source that provides the database, they'll get command-not-found by default; and if they don't use such a source, there'll be no evaluation error.
