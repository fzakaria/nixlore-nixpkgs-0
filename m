From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Thu, 06 Nov 2025 16:48:56 +0000
Message-ID: <458867.c3498311819@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3498311819
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thoughts:

1. In #442965 I messed up by changing a [documented feature](https://nixos.org/manual/nixpkgs/stable/#var-go-CGO_ENABLED) of the `CGO_ENABLED` flag without any corresponding change in docs or a breaking change note, due to not realizing this was a breaking change / load bearing behavior.
    a. It's a shame none of the go maintainers caught this on that PR; it would have been nice to know earlier.
3. It's the release month and that change has yet to reach `nixos-unstable`. We should revert the breakage reported in #456953 for `CGO_ENABLED=0` by merging this PR, having this change this close before branch off is not nice.
4. In the long term having `CGO_ENABLED=0` go packages in the main package set not have ASLR is not good. We should revisit this after branch-off. Some potential paths after that, in order of my preference:
    a. Teach go to support `-static-pie` equivalent exes. `ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), static-pie linked, not stripped`. These get ASLR and are fully self contained. Would need to work with go upstream for this, they might not be interested or have bandwidth.
    b. Revert `go: set buildmode=exe when CGO_ENABLED=0` and update documentation and release notes to suggest setting `buildmode=exe` when a fully self contained binary is required. This would not require further upstream changes. People copying nixpkgs `CGO_ENABLED=0` go packages into containers without a `/nix/store` would have breakage, and have to set `buildmode=exe` for their builds.
    c. Do nothing. Leave `CGO_ENABLED=0` packages in the main package set without ASLR and as fully static executables. I don't think this is a good choice as we'd be losing a hardening feature for >100 packages to satisfy a requirement that doesn't apply for typical NixOS usecases.

ccing @NixOS/security for input on undoing this hardening improvement for 25.11 and plans to revisit after branch-off.
