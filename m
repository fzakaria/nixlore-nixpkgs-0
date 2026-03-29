From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Sun, 29 Mar 2026 09:27:22 +0000
Message-ID: <504588.c4149780143@nixpkgs.nixlore.dev>
In-Reply-To: <504588@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#issuecomment-4149780143
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 Thanks for the review! All four points addressed:

1. X11 libs → lowercase (`libx11`, `libxcursor`, `libxrandr`, `libxi`)
2. `makeWrapper` → `makeBinaryWrapper`
3. Added `# OR` comment on `mit` license
4. Removed `mainProgram`

Additional improvements:
- Removed `wayland-protocols` (unused by Rust winit/wgpu packages)
- `testers.testVersion` → `versionCheckHook` (matches current alacritty pattern)
- `lib.optionals withGui [ "gui" ]` → `lib.optional withGui "gui"`
