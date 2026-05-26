From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rclone: fails to build on darwin
Date: Tue, 26 May 2026 13:47:42 +0000
Message-ID: <524220.c4544645344@nixpkgs.nixlore.dev>
In-Reply-To: <524220@nixpkgs.nixlore.dev>
References: <524220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524220#issuecomment-4544645344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> emoved the Darwin `macfuse-stubs` build path while moving

fuse3 is an alias to macfuse-stubs on darwin, so that was correct, but I missed the build tag.

```
8296:  fuse3 = lowPrio (
8297-    if stdenv.hostPlatform.isDarwin then
8298:      macfuse-stubs.override { isFuse3 = true; }
8299-    else
8300-      fusePackages.fuse_3
8301-  );
```
