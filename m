From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: 0.11 -> 0.12
Date: Fri, 24 Jul 2026 12:25:37 +0000
Message-ID: <540564.c5069822712@nixpkgs.nixlore.dev>
In-Reply-To: <540564@nixpkgs.nixlore.dev>
References: <540564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540564#issuecomment-5069822712
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #545221: since 0.12.1 upstream migrated off dbus-python/pygobject3 to dbus-fast, and 0.12.2 adds `throttled_version.py`, imported by the daemon at startup — so a version+hash-only bump builds fine but the service then fails with ImportError at start. The new PR swaps the python deps, installs the new module, drops the now-unused GLib wrapper machinery and adds versionCheckHook.
