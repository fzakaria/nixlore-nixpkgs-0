From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Wed, 14 Oct 2026 18:45:44 +0000
Message-ID: <569770.c6175749702@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6175749702
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed an update:

- **Darwin build fix**: Thanks @GaetanLepage for running `nixpkgs-review`! The failure was due to an `optionalString` line continuation issue where an empty line on Darwin caused bash to treat `--set` as an unknown command. Restructured `wrapProgram` so it works cleanly on both Darwin and Linux.
- **Schemas**: Thanks @delafthi for spotting where `config.json` was located. Bumped to `2.0.27` so we now have the real static `config.json` alongside `theme.json` and the generated `cli.json`, and export all three via `passthru.jsonschema`.
- @staticdev We originally had this PR as an in-place upgrade, but @graham33 and @delafthi asked to package v2 separately at first so users can test it side-by-side with v1 without breaking their current setups or Home Manager configs. Keeping `opencode2` separate during this transition period feels safer, and we can replace `opencode` with v2 once it has had some real-world testing.
