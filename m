From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: compile with systemd support flag
Date: Wed, 01 Oct 2025 16:09:11 +0000
Message-ID: <440226.c3357120503@nixpkgs.nixlore.dev>
In-Reply-To: <440226@nixpkgs.nixlore.dev>
References: <440226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226#issuecomment-3357120503
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a short glance over the patch and noticed something odd so I compared it with upstream.
Why does the nixpkgs patch use the install prefix directly, rather than have the *bin* directory in between?

```patch
diff --git a/upstream b/pr
index c4d1e4f..9ceedac 100644
--- a/upstream
+++ b/pr
@@ -191,9 +169,9 @@ index 6644508cf0dea..0933676d2aca0 100644
 -ExecStart=/usr/bin/rbdmap map
 -ExecReload=/usr/bin/rbdmap map
 -ExecStop=/usr/bin/rbdmap unmap-all
-+ExecStart=@CMAKE_INSTALL_PREFIX@/bin/rbdmap map
-+ExecReload=@CMAKE_INSTALL_PREFIX@/bin/rbdmap map
-+ExecStop=@CMAKE_INSTALL_PREFIX@/bin/rbdmap unmap-all
++ExecStart=@CMAKE_INSTALL_PREFIX@/rbdmap map
++ExecReload=@CMAKE_INSTALL_PREFIX@/rbdmap map
++ExecStop=@CMAKE_INSTALL_PREFIX@/rbdmap unmap-all

  [Install]
  WantedBy=multi-user.target
```

You mentioned you had to adjust something, but I'm confused as to why there's this discrepancy given that there *is* a *bin* directory on our end too:

```console
% find /nix/store/3c9migshmrcypwsvkql98n7l72ignhw1-ceph-19.2.2 -name rbdmap
/nix/store/3c9migshmrcypwsvkql98n7l72ignhw1-ceph-19.2.2/bin/rbdmap
```

I believe you that it's required (again, just had a glance at it, haven't even built it), it just looks strange to me and as if there's another issue hiding in our packaging perhaps (though it could be intentional as well, I'll have to have a look).
