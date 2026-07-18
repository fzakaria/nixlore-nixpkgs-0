From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sat, 18 Jul 2026 12:29:53 +0000
Message-ID: <537215.c5011253362@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5011253362
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on NixOS 26.05 (x86_64, Plasma Wayland). Package builds and launches fine — login UI comes up, SSO opens the system browser via xdg-utils, and the Cowork/FHS wiring (qemu, OVMF including *_4M, virtiofsd, kvm passthrough) looks correct. I didn’t fully exercise Cowork end-to-end (no subscription here).

A few runtime gaps showed up: Chromium can’t dlopen libEGL.so.1 unless libglvnd (and /run/opengl-driver/lib) are on the library path/FHS; dieWithParent = false leaves orphan Electron processes; and the ASAR Cowork path patches should use --replace-fail so upstream string drift fails the build instead of shipping a broken VM. I have a small local patch for those if useful.
