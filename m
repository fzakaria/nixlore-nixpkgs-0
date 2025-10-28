From: "blm768" <blm768@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: fix configuration path
Date: Tue, 28 Oct 2025 15:32:58 +0000
Message-ID: <451426.c3457107830@nixpkgs.nixlore.dev>
In-Reply-To: <451426@nixpkgs.nixlore.dev>
References: <451426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451426#issuecomment-3457107830
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you determine that is a fix?

I searched `nixpkgs` for both `/etc/xkb` and `/etc/X11/xkb`. Only the latter exists, either in the source or on my running NixOS system.

> It matches what upstream is doing.

That may be the case, but it doesn't match what NixOS is doing.

> Maybe kmscon needs patching as suggested in https://github.com/NixOS/nixpkgs/pull/415214#issuecomment-3175173512

Based on my reading of the `kmscommon` and `xkbcommon` sources, the choice of configuration file location is entirely under `xkbcommon`'s control.

> Or updating libxkbcommon might help as it references the path change (did not look deeper into it)

Based on the [release notes](https://xkeyboard-config.freedesktop.org/blog/2-45-release/#breaking-changes-2), only paths under `/usr/` have changed with the new version.
