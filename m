From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 15 Oct 2026 17:13:45 +0000
Message-ID: <569770.c6197908209@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6197908209
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for the discussion and guidance!

I have refactored this PR into a direct in-place upgrade of `opencode` and `opencode-desktop` to the latest `2.0.29`:
- Dropped the separate `opencode2` packages so `opencode` directly provides v2.
- Switched `node_modules` to a single unified `outputHash` using `--cpu=* --os=*` and cleaned up `.exe` files, so `nix-update-script` can update it automatically.
- Exported all three schemas (`cli.json`, `config.json`, and `theme.json`) in `passthru.jsonschema`.
- Removed the legacy v1 database workaround script.
- Fixed the Darwin `wrapProgram` argument ordering.
- Updated `opencode-desktop` to 2.0.29 on `electron_44` with the bundled v2 CLI.

Both packages build and pass tests locally. Ready for another look!
