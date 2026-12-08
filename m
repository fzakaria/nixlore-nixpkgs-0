From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carillon: init at 1.0.0
Date: Tue, 08 Dec 2026 06:26:47 +0000
Message-ID: <593873.r6235353409@nixpkgs.nixlore.dev>
In-Reply-To: <593873@nixpkgs.nixlore.dev>
References: <593873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593873#pullrequestreview-6235353409
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and links fine here on x86_64-linux with default features, thanks.

- The `dbus'` aarch64 override only applies when `systemDbus` is true, which the default build never hits (no dbus in the closure). Was it tested, and is the failure reproducible outside a static link? If not, I'd drop it.
- Same questions as on #593850: the Windows sqlite override (better in the sqlite derivation?) and the `__darwinAllowLocalNetworking` comment vs `--bins`.
