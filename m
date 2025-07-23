From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: add patch to fix crashing on darwin
Date: Wed, 23 Jul 2025 08:20:33 +0000
Message-ID: <427036.c3106449475@nixpkgs.nixlore.dev>
In-Reply-To: <427036@nixpkgs.nixlore.dev>
References: <427036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427036#issuecomment-3106449475
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I was planning on submitting this at some point, but it's good that it's already taken care of :)

BTW, I also set `propagatedSandboxProfile` as fakeroot uses System V IPC to communicate with the daemon (faked):

```
  propagatedSandboxProfile = ''
    ; Allow SYSV semaphores and shared memory.
    (allow ipc-sysv*)
  '';
```

[Recent releases of Nix already allow this in the default sandbox profile](https://github.com/NixOS/nix/commit/372d5a441e1a6fe61740609ac622f53dc77229a3) but some implementations, including Lix, do not. Sandboxed builds which depend on fakeroot will otherwise fail due to permission errors.
