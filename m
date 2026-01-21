From: "BachErik" <BachErik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: fix desktop entry, so other programs can open jetbrains-toolbox
Date: Wed, 21 Jan 2026 16:04:47 +0000
Message-ID: <453271.c3779192805@nixpkgs.nixlore.dev>
In-Reply-To: <453271@nixpkgs.nixlore.dev>
References: <453271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453271#issuecomment-3779192805
X-GitHub-Login: BachErik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ners
I tried `copyDesktopItems`, but with `buildFHSEnv` it doesn’t behave like in a normal `stdenv.mkDerivation` setup - in my builds, `desktopItems`/`copyDesktopItems` didn’t populate `$out/share/applications`.

To keep this PR focused on enabling the `jetbrains:` URL handler, I switched to generating the entry via `makeDesktopItem` and installing the resulting `.desktop` explicitly in `extraInstallCommands`. That keeps `MimeType=x-scheme-handler/jetbrains` and `Exec=jetbrains-toolbox %U` under Nix control and avoids shipping the upstream desktop file.

If you’d prefer wiring this up through `copyDesktopItems`, I can refactor, but I wanted to avoid a bigger change (e.g. `symlinkJoin` / dropping `buildFHSEnv`).
