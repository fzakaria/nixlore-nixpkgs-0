From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: `withAddons` causes spurious config update warnings
Date: Thu, 09 Oct 2025 22:06:57 +0000
Message-ID: <447179.c3387625056@nixpkgs.nixlore.dev>
In-Reply-To: <447179@nixpkgs.nixlore.dev>
References: <447179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447179#issuecomment-3387625056
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Themes packaged with the ReColor don't necessarily have to be compatible, because of the version field. For example, a `2.0` theme would get automatically migrated to the current version when loaded. See https://github.com/AnKing-VIP/AnkiRecolor/blob/main/src/addon/migrate.py
While there are no issues with the current `3.0` > `3.1`, what you're doing could lead to undefined breakage in future updates.
The real problem here is that ReColor updates the version in the config even when there's no other changes like the current `3.0` > `3.1`. That's kind of inconvenient for us, so I've opened a PR to improve that behavior: https://github.com/AnKing-VIP/AnkiRecolor/pull/48
I'll either update ReColor in nixpkgs if/when that PR is merged or include it as a patch in nixpkgs, so if you use `3.1` now, you won't have to update anything unless there's an actual config format change.
