From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Fri, 08 May 2026 11:39:18 +0000
Message-ID: <505419.c4406112836@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#issuecomment-4406112836
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BlueManCZ thanks for the heads-up! Rebased onto **v0.2.0** (`0b2cdbe`). Summary of the push:

- `hyprmod`: bumped to 0.2.0, src now uses the v0.2.0 tag instead of the dev pin
- `hyprland-config`: 0.4.0 → 0.4.5
- `hyprland-monitors`: 0.4.0 → 0.5.0
- `hyprland-state`: 0.2.0 → 0.2.1
- `hyprland-schema` (0.4.0) and `hyprland-socket` (0.9.1) already at the upstream-required minimums
- `pythonRelaxDeps = [ "pygobject" ]` added - nixpkgs ships pygobject 3.54.5 but your pyproject pins `>=3.56.2`. Built and import-checked fine; flagging in case the API delta matters for runtime
- desktop entry, scalable icon, and AppStream metainfo now installed under `$out/share/{applications,icons/hicolor/scalable/apps,metainfo}` via `postInstall`
- added `__structuredAttrs = true;` everywhere to satisfy the new NPV-166 vet rule
