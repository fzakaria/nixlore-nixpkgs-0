From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coderabbit-cli: init at 0.9.6
Date: Fri, 30 Oct 2026 01:13:19 +0000
Message-ID: <576538.c6512466862@nixpkgs.nixlore.dev>
In-Reply-To: <576538@nixpkgs.nixlore.dev>
References: <576538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576538#issuecomment-6512466862
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just for fun i let coderabbit review this and it found two things:
```
  minor [Functional Correctness]
  → pkgs/by-name/co/coderabbit-cli/update.sh:13

  Validate every checksum before editing package.nix.

  If SHA256SUMS lacks one expected entry, the exact awk lookup returns
  an empty hash and the update stops after Line 13 has changed the version.
  Earlier loop iterations can also leave new hashes beside old ones. Collect
  and validate all four hashes first. Apply the version and hash edits only
  after validation succeeds.

  Also applies to: 16-16


────────────────────────────────────────────────────────────────────────
  minor [Functional Correctness]
  → pkgs/by-name/co/coderabbit-cli/package.nix:66

  Install the documented cr command.

  The package installs only coderabbit, but CodeRabbit documents cr as
  its short command. A user who runs a documented command such as `cr
  review gets “command not found.” Add a cr` symlink beside the installed
  binary. (docs.coderabbit.ai)
```
