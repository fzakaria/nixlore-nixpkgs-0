From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: macOS 27 Golden Gate permissions issues
Date: Mon, 07 Sep 2026 18:04:29 +0000
Message-ID: <559515.c5574238193@nixpkgs.nixlore.dev>
In-Reply-To: <559515@nixpkgs.nixlore.dev>
References: <559515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559515#issuecomment-5574238193
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the current nixpkgs packages:

| Package | State | Reason |
|---|---|---|
| `firefox` | Fixed | <https://github.com/NixOS/nixpkgs/pull/556611> |
| `discord` | Not affected | Darwin preserves upstream signatures with `dontStrip = true`: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/discord/darwin.nix#L80> |
| `google-chrome` | Not affected | Darwin preserves the complete upstream bundle with `dontFixup = true`: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-chrome/package.nix#L319> |
| `brave` | Fix open | The ZIP lacks Brave's Team ID and nested binaries were stripped. The fix switches Brave and Brave Origin to signed DMGs and disables stripping: <https://github.com/NixOS/nixpkgs/pull/560971> |
| `wasabiwallet` | N/A | The nixpkgs package is `x86_64-linux` only: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/wa/wasabiwallet/package.nix#L81> |
| `exodus` | N/A | The nixpkgs package supports Linux only: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ex/exodus/package.nix#L116> |
| `ledger-live-desktop` | N/A | The nixpkgs package is `x86_64-linux` only: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/le/ledger-live-desktop/package.nix#L51> |

“Not affected” here means nixpkgs preserves the expected upstream vendor identity; I did not runtime-test these packages on macOS 27.

Prepared with Codex (`gpt-5.6-sol`, high reasoning).
