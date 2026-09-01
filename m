From: "adamcik" <adamcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use production channel
Date: Tue, 01 Sep 2026 12:43:48 +0000
Message-ID: <558549.c5494125115@nixpkgs.nixlore.dev>
In-Reply-To: <558549@nixpkgs.nixlore.dev>
References: <558549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558549#issuecomment-5494125115
X-GitHub-Login: adamcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update this to use a `--run` with `makeWrapper` and tested the following:

```
# Legacy DB selected automatically when canonical DB is absent
$ opencode db path
Detected legacy nixpkgs OpenCode database at ~/.local/share/opencode/opencode-stable.db.
Continuing to use it for compatibility.
See https://github.com/NixOS/nixpkgs/pull/558549 for migration instructions.
Set NIXPKGS_OPENCODE_DISABLE_LEGACY_DB_WORKAROUND=1 to disable this workaround.
~/.local/share/opencode/opencode-stable.db

# Explicit upstream override takes precedence
$ OPENCODE_DB=opencode-stable.db opencode db path
~/.local/share/opencode/opencode-stable.db

# nixpkgs workaround can be disabled
$ NIXPKGS_OPENCODE_DISABLE_LEGACY_DB_WORKAROUND=1 opencode db path
~/.local/share/opencode/opencode.db

# Migration notice is only shown when stderr is a TTY
$ opencode db path 2>&1 | cat
~/.local/share/opencode/opencode-stable.db
```
