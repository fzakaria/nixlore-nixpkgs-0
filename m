From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Fri, 16 Oct 2026 17:11:49 +0000
Message-ID: <569770.c6220752383@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6220752383
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for the reviews!

I have rebased the PR onto the latest `master` and addressed all review comments:
- **Rebase onto master**: Resolved merge conflicts against `master` (`1.19.0`), incorporating the ripgrep PATH discovery improvement (`--suffix PATH`) and preserving `OPENCODE_VERSION = finalAttrs.version;` in `opencode-desktop`.
- **Restored comments**: Restored all accidentally dropped comments in `opencode/package.nix` and `opencode-desktop/package.nix` (regarding Windows `.exe` pruning, musl prebuilts, and macOS sandbox code signing).
- **Cleaned up `passthru`**: Removed redundant `node_modules` from `passthru` since it is already exposed as a derivation attribute.
- **Robust `wrapProgram` handling**: Structured `wrapProgram` flags via a bash array to cleanly handle conditional Darwin/Linux arguments without backslash-continuation issues.

Both `opencode` and `opencode-desktop` build and pass tests cleanly.

Tagging @KeyZox71, @delafthi, @staticdev, and @MattSturgeon (as well as maintainers @graham33, @DuskyElf, @xiaoxiangmoe) for final validation. Thank you all for your help and guidance!
