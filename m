From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: clean up 'meta = with lib; { ... }'
Date: Sun, 14 Sep 2025 09:33:03 +0000
Message-ID: <442787.c3289391838@nixpkgs.nixlore.dev>
In-Reply-To: <442787@nixpkgs.nixlore.dev>
References: <442787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442787#issuecomment-3289391838
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a quick draft of a tiny first step of the approach I outlined on Matrix: https://github.com/technowledgy/refactor-tractor/pull/14

Most of the code in there is glue and tests for the replacement. It's a rather simple treesitter query to replace only `maintainers` with `lib.maintainers`. The same can be done for various other fields easily. And then `nixf-diagnose` to clean up the unused `with lib;`. Personally, I'd trust that approach much more, because complexity of each step is much smaller.
