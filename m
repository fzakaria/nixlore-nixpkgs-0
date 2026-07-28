From: "pseb" <pseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindwtr: init at 1.1.0
Date: Tue, 28 Jul 2026 08:25:53 +0000
Message-ID: <545524.c5101749455@nixpkgs.nixlore.dev>
In-Reply-To: <545524@nixpkgs.nixlore.dev>
References: <545524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524#issuecomment-5101749455
X-GitHub-Login: pseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
All review points addressed:

- `maintainers: add pseb` split into its own commit, before the package commit
- `runHook` calls added to `buildPhase` / `installPhase`
- `writableTmpDirAsHomeHook` replaces the manual `HOME` export
- dropped the redundant `outputHashAlgo`
- added `--cpu="*" --os="*"` — the `outputHash` did change, so there were
  indeed platform-specific deps
- switched to the `finalAttrs` pattern

Rebuilt and launched on x86_64-linux; tray icon works. Thanks for the review!
