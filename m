From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rxvt-unicode: fix themed cursors on Linux
Date: Fri, 13 Nov 2026 13:56:23 +0000
Message-ID: <587689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587689
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

urxvt and urxvtd fall back to the fixed-size X cursor font even when an Xcursor theme and size are configured. Xlib dynamically loads libXcursor, which is not available in their runtime library search path.

Add libXcursor to both executables' runtime dependencies and RPATH in postFixup, following the existing Linux Lucid Emacs packaging fix. This also fixes daemon-backed terminals and the unwrapped package. The change is Linux-only because it uses patchelf.

Related issue: https://github.com/NixOS/nixpkgs/issues/24137

Validation on x86_64-linux:

- Built rxvt-unicode-unwrapped from the patched Nixpkgs checkout.
- A sandboxed Xvfb/XFixes test reproduced a 9x16 cursor in the original executable when requesting size 64.
- Patched standalone and daemon-backed terminals produced 32x32 and 64x64 cursor images for the corresponding requested sizes, using the Bibata-Modern-Amber theme. LD_PRELOAD and LD_LIBRARY_PATH were unset.
- Verified libXcursor.so.1 is in DT_NEEDED for urxvt and urxvtd.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587689
base-commit: 5756ccb1257471c3c59ecc15767ccc9bb973b41d
