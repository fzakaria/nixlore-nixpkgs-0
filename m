From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Tue, 27 Oct 2026 08:09:32 +0000
Message-ID: <545384.c6436851795@nixpkgs.nixlore.dev>
In-Reply-To: <545384@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#issuecomment-6436851795
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the current head (9eca752) rebased onto master (c1db351). Two things are still broken:

- `lib.genAttrs cfg.libraryPath` (the typo from h7x4's suggestion) is still there, so any configuration with `services.lidarr.enable = true` fails to evaluate with `attribute 'libraryPath' missing`, `nixosTests.lidarr` included, whether or not `libraryPaths` is set.
- `ProtectControlGroup = true;` should be `ProtectControlGroups`. systemd ignores the unknown key, so that protection is currently off.

With both fixed, the hardening itself held up in a VM test that extends `nixosTests.lidarr` with `libraryPaths = [ "/srv/music" ]`:

- the web UI loads, and database writes through the API work (`POST /api/v1/tag`);
- `/srv/music` is visible inside the `RootDirectory` and accepted as a root folder (`accessible: true`);
- after a restart, the journal has no `EPERM`, `SIGSYS` or permission denials, and `NRestarts=0`.

(The only errors logged were outbound connections failing, as the VM has no internet.)

This testing and the comment were done with Claude Code (Claude Opus 5.5); I went through the results before posting.
