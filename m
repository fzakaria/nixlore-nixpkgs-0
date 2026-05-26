From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: fix build on Darwin
Date: Tue, 26 May 2026 06:19:54 +0000
Message-ID: <524323.c4541014788@nixpkgs.nixlore.dev>
In-Reply-To: <524323@nixpkgs.nixlore.dev>
References: <524323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524323#issuecomment-4541014788
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-ran this locally with:
```console
nixpkgs-review pr 524323 --systems aarch64-darwin --no-shell --print-result
```
and got `rclone` in the built set:
```text
7 packages built:
backrest git-annex-remote-rclone prometheus-restic-exporter rclone redu restic restique

4 packages failed to build:
celeste python313Packages.rclone-python python314Packages.rclone-python resticprofile
```
The `rclone` log in the earlier comment also reaches `Finished versionCheckPhase`
and shows `go/tags: cmount`, so the original Darwin `<fuse.h>` failure appears
to be fixed.
