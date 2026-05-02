From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: don't leak occ commands to journal
Date: Sat, 02 May 2026 23:27:04 +0000
Message-ID: <515392.c4364942365@nixpkgs.nixlore.dev>
In-Reply-To: <515392@nixpkgs.nixlore.dev>
References: <515392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515392#issuecomment-4364942365
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmdline is also being recorded by journald, you just don't see it by default. Remember, journald has a binary format with a bunch of additional metadata.

E.g. `journalctl --unit nextcloud-setup.service --output verbose _COMM=.php-wrapped` leaks the full command including the `--admin-user` and `--admin-pass` from `nextcloud-setup.services`[^1] in e.g. `nixosTests.nextcloud.basic33`:

```
Sat 2026-05-02 23:19:54.918722 UTC [s=82c3590e4d51486ca94a1cea68d1b723;i=395;b=fa4813cebf2e4f1eb3fd613f4e392787;m=14dd367;t=650ddef695f42;x=a8c98ae3e474cdf1]
    _BOOT_ID=fa4813cebf2e4f1eb3fd613f4e392787
    _HOSTNAME=nextcloud
    PRIORITY=6
    SYSLOG_FACILITY=3
    _SYSTEMD_SLICE=system.slice
    _TRANSPORT=stdout
    _MACHINE_ID=55bf64c15e7f4ddb855610a96ad91234
    _RUNTIME_SCOPE=system
    _CAP_EFFECTIVE=0
    _UID=998
    _GID=998
    _STREAM_ID=242eadeaf57b4968b82be5a78f104e42
    SYSLOG_IDENTIFIER=nextcloud-setup-start
    MESSAGE=Nextcloud was successfully installed
    _PID=973
    _COMM=.php-wrapped
    _EXE=/nix/store/m13fg5a8bfmzh5x6mch5g2r2n1b582iw-php-8.4.20/bin/php
    _CMDLINE=/nix/store/1x2hkzz7szyrr1idxlk41ha2wgcbpmgf-php-with-extensions-8.4.20/bin/php occ maintenance:install --admin-pass hunter2 --admin-user root --data-dir /var/lib/nextcloud-data/data --database sqlite --database-host localhost --database-name nextcloud --database-pass "" --database-user nextcloud
    _SYSTEMD_CGROUP=/system.slice/nextcloud-setup.service
    _SYSTEMD_UNIT=nextcloud-setup.service
    _SYSTEMD_INVOCATION_ID=3445c2056203402a8ff04867870a90a9
```

This can be reproduced by either running the VM test interactively or by applying the following patch. `_COMM=.php-wrapped` is used to cut down some of the noise for this demostration and may be dropped.

```diff
diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
index 6062e198269c..a525f8a35754 100644
--- a/nixos/tests/nextcloud/basic.nix
+++ b/nixos/tests/nextcloud/basic.nix
@@ -122,6 +122,8 @@ runTest (
 
         with subtest("secrets"):
             assert "foobar" == nextcloud.succeed("nextcloud-occ config:system:get mysecret").strip()
+
+        print(nextcloud.succeed("journalctl --unit nextcloud-setup.service --output verbose _COMM=.php-wrapped"))
       '';
   }
 )
```


[^1]: https://github.com/NixOS/nixpkgs/blob/3ad5460ff7a0902724b5959d0bd5946ef6a8e451/nixos/modules/services/web-apps/nextcloud.nix#L1379-L1380
