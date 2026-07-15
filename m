From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rmfakecloud: add dataDir option
Date: Wed, 15 Jul 2026 00:16:53 +0000
Message-ID: <496769.rc3583537808@nixpkgs.nixlore.dev>
In-Reply-To: <496769.rc2909874004@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev> <496769.rc2909874004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769#discussion_r3583537808
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -76,72 +88,88 @@ in
> [...]
> +
> +      tmpfiles.settings."10-rmfakecloud".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
> +        user = "root";
> +        group = "root";
> +        mode = "0700";
> +      };
> +
> +      mounts = lib.optional isCustomDataDir {

My understanding is that, StateDirectory should be chowned by systemd on service start (but since it didn't work for you I might be misremembering), and BindPaths is "you're on your own" (so with DynamicUser that means world-writeable? Or perhaps a PreStart could use the dynamic user somehow to chown, I didn't check)

I'd need to run some tests...
Ah, well, apparently StateDirectories can't be absolute paths so that wouldn't work for you?

```
# systemd-run -p DynamicUser=yes -p StateDirectory=/opt/foo -P /bin/sh
Failed to start transient service unit: StateDirectory= path is absolute: /opt/foo
 systemd-run -p DynamicUser=yes -p StateDirectory=../../../../opt/foo -P /bin/sh
Failed to start transient service unit: StateDirectory= path is not normalized: ../../../../opt/foo
```

ExecStartPre does seem to work (note the `+` making it run as root, but `$USER` env is set)
```
systemd-run -p DynamicUser=yes -pExecStartPre='+/usr/bin/sh -c "mkdir -p /opt/foo; chown -R $USER: /opt/foo"' -P /bin/sh -c 'ls -ld /opt/foo'
drwxr-xr-x 1 run-p3762000-i3762300 run-p3762000-i3762300 0 Jul 15 09:15 /opt/foo
```

I'm honestly not fond of ExecStartPre, but it'd only be set if datadir is configured, so that's fine with me.
