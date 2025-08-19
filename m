From: "joslynesser" <joslynesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: 1.2.0 -> 1.3.0
Date: Tue, 19 Aug 2025 01:47:07 +0000
Message-ID: <434800.c3198945430@nixpkgs.nixlore.dev>
In-Reply-To: <434800@nixpkgs.nixlore.dev>
References: <434800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434800#issuecomment-3198945430
X-GitHub-Login: joslynesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out the error. It looks like `1.3.0` introduced a dependency on `librusty_v8`, which needs to be fetched due to package build running in sandbox mode without network access. Followed the strategy used in the `deno` package: https://github.com/NixOS/nixpkgs/blob/c14b2ae67e4841451196a09476d5fbe4ec3faf55/pkgs/by-name/de/deno/package.nix
