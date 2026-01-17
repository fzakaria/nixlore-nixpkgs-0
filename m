From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redmine: Fails to start after update
Date: Sat, 17 Jan 2026 23:59:58 +0000
Message-ID: <481126.c3764501434@nixpkgs.nixlore.dev>
In-Reply-To: <481126@nixpkgs.nixlore.dev>
References: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126#issuecomment-3764501434
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just looked into the issue and it does not seem related to Redmine or the recent update. The issue appears with older Redmine versions, fresh installs and Redmine installations updated from an older version to the newest one.

```
redmine-pre-start[428876]: LoadError: cannot load such file -- /nix/store/wiw1150ijkm08lp7ai6wvq2vadqzpslq-redmine-6.0.8/share/redmine/config/application (LoadError)
```

This log line says it. The package symlinks several directories to `/run/redmine`, like this config directory, since the Nix store is read-only and either the NixOS module or Redmine needs access to these directories. However, the directories in /run are usually temporary. They are created at service startup and deleted after service shutdown, but Systemd does not create the `/run/redmine` directory. It is created at the very first startup though when Redmine starts the first time. It's not created the second time, for example when doing `systemctl stop redmine && systemctl start redmine`.

That's what I have figured out so far. So I think the issue is somewhere around Systemd.
