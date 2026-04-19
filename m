From: "e1618033" <e1618033@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Internxt drive
Date: Sun, 19 Apr 2026 18:36:19 +0000
Message-ID: <511247.c4276554907@nixpkgs.nixlore.dev>
In-Reply-To: <511247@nixpkgs.nixlore.dev>
References: <511247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511247#issuecomment-4276554907
X-GitHub-Login: e1618033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Default question -- can we build this in Nix instead of using prebuild binary?

The source code is available at https://github.com/internxt/drive-desktop-linux (AGPL-3.0), however building from source is non-trivial for the following reasons:

The app is built with Electron + Webpack + TypeScript and requires prefetching all node_modules via fetchNpmDeps or pnpmDeps
It includes native Node.js addons (better-sqlite3, virtual drive adapter) that must be compiled against a specific Electron version
The Linux-specific repo (drive-desktop-linux) appears to bundle pre-built assets from the main drive-desktop repo

A source build would follow the electron-* pattern used by packages like bitwarden or element-desktop, but is significantly more involved. I'm happy to attempt it in a follow-up PR if the AppImage approach is not acceptable.
For reference, there is an existing nixpkgs issue requesting this package: https://github.com/NixOS/nixpkgs/issues/308437
