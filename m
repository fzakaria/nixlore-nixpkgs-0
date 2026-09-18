From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immichframe: 1.0.37.0 -> 1.0.39.0
Date: Fri, 18 Sep 2026 20:21:46 +0000
Message-ID: <564632.c5735724513@nixpkgs.nixlore.dev>
In-Reply-To: <564632@nixpkgs.nixlore.dev>
References: <564632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564632#issuecomment-5735724513
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is failing tests due to this breaking change: https://github.com/immichFrame/ImmichFrame/pull/698. There's now a sqlite database that immichframe tries (and fails) to open:

```
$ journalctl -u immichframe
...
machine # [  270.939847] ImmichFrame.WebApi[3645]: Unhandled exception. ImmichFrame.Core.Exceptions.ImmichFrameException: Cannot open the settings database in '/nix/store/9dra9d2y5d755v82c1y4qq2dk5qjrvap-Config'. The config directory has to exist and be writable by the user ImmichFrame runs as (uid 1000 in the official Docker image). For a bind mount, fix it on the host with 'chown -R 1000:1000 /path/to/config'; a read-only mount does not work.
```

That's probably an easy enough fix, but the really disappointing change is:

> The database is now the source of truth. Your existing Settings.yml/Settings.json is imported once on the first start into a SQLite database (immichframe.db) in the config directory. After that, edits to that file are ignored — change settings in the admin UI instead.

Which really does not play nicely with how this module is structured. I'm going to reach out to upstream and see how committed they are to this change: https://github.com/immichFrame/ImmichFrame/discussions/708
