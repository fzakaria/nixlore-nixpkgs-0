From: "sashomasho" <sashomasho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] viber: fix missing deps and libxml2 valuePush compat for 27.3.0.2
Date: Fri, 19 Jun 2026 17:31:21 +0000
Message-ID: <533364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533364
X-GitHub-Login: sashomasho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Viber 27.3.0.2 fails to start on current nixos-unstable due to several missing dependencies and a libxml2 ABI incompatibility.

Fixes:
  - Add libxshmfence to libPath (missing, causes immediate crash on launch)
  - Add libxcb-cursor and libxcb-util to libPath (required by the Qt xcb platform plugin since Qt 6.5)
  - Build a libxml2-compat.so shim and inject it via LD_PRELOAD to re-export valuePush/valuePop with the LIBXML2_2.4.30 version tag — Qt6WebEngine bundled in Viber 27.x was compiled against libxml2 < 2.13 where these were public API; libxml2 2.13+ renamed them to xmlXPathValuePush / xmlXPathValuePop and dropped the old versioned exports

Tested on: NixOS unstable (nixos-unstable 567a49d), x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533364
base-commit: 08fd78c2a3155c0e29058f4ec84a0badb8c0309d
