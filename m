From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Mon, 02 Nov 2026 20:16:28 +0000
Message-ID: <582335.c6587446898@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#issuecomment-6587446898
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102201628.aNVFy9eZLVgrCqwvd1N3Pr4pSiWzD0VJentQpti5h-A@z>

Addressed in 48f85764404487e8c5c2372f2ac4f4f6d1d8b2ca.

- The AppArmor attachment now matches the packaged executable’s exact canonical store path.
- The profile name and filename include the browser’s store hash. An existing cache-only profile, or one for an older store result, cannot satisfy setup’s existence check. Running setup installs and loads the new profile while keeping older profiles available to other installations.
- Setup’s library diagnostics now use the same packaged executable as the renderer and ignore cached downloads.
- Added `Closes #582297` to the description.

Validation passed: full `t3code` rebuild; generated-profile parsing; a restricted-host filesystem fixture covering old/current profiles; and an AppArmor-enabled NixOS VM confirming that the running browser attaches to the generated profile with its sandbox enabled. A before/after CLI check also reproduced the stale-cache diagnostic and verified the fix. A full Ubuntu restricted-userns test is not claimed.

Assisted by Codex (gpt-6.1-sol).
