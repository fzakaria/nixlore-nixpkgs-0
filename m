From: "marcelmanz" <marcelmanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protonmail-desktop: add X11 fallback
Date: Sat, 14 Mar 2026 17:57:43 +0000
Message-ID: <499876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499876
X-GitHub-Login: marcelmanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a `PROTONMAIL_FORCE_X11` env variable option that users can set to force
ProtonMail Desktop to run under X11/XWayland instead of native Wayland, given
that under wayland the app gets a segfault.

This provides an escape hatch without breaking native Wayland support for everyone else.

Usage:
```bash
PROTONMAIL_FORCE_X11=1 proton-mail
```

Testing:
- [x] Built on x86_64-linux
- [x] Tested that the package launches
- [x] Verified that PROTONMAIL_FORCE_X11=1 forces XWayland mode

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499876
base-commit: 5750300afceb5577a270ef84dc170aa75ec7a2b7
