From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nut: fix systemd units to more closely match upstream units
Date: Mon, 23 Nov 2026 21:22:51 +0000
Message-ID: <530197.c7114382951@nixpkgs.nixlore.dev>
In-Reply-To: <530197@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197#issuecomment-7114382951
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, fair enough.

A couple of things still:

1. It seems that you force pushed back to an older revision before the changes requested by @stebalien ?

2. Couldn't we replace the patch by just `substituteInPlace`? Something like this:

```nix
substituteInPlace configure.ac \
  --replace-fail \
    SYSTEMD_SUPPORTS_DAEMON_TYPE_NOTIFY=no \
    SYSTEMD_SUPPORTS_DAEMON_TYPE_NOTIFY=yes \
  --replace-fail \
    SYSTEMD_SUPPORTS_DAEMON_TYPE_NOTIFY_RELOAD=no \
    SYSTEMD_SUPPORTS_DAEMON_TYPE_NOTIFY_RELOAD=yes
```

3. The pid file location is dynamically derived and depends on the build host layout, I think we should fix it with `--with-pidpath=/run`.
