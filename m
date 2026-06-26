From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 3.6.14 -> 3.6.15
Date: Fri, 26 Jun 2026 11:38:35 +0000
Message-ID: <535427.c4809240603@nixpkgs.nixlore.dev>
In-Reply-To: <535427@nixpkgs.nixlore.dev>
References: <535427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535427#issuecomment-4809240603
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build fails on aarch64-darwin:
```
(node:59923) Warning: File descriptor 16 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ YN0000: └ Completed in 13s 781ms
➤ YN0000: ┌ Link step
➤ YN0001: │ Error: While persisting /nix/var/nix/b/0nr3ai0dcdybsvxzdxsbf5jjhc/source/.yarn/cache/tar-npm-7.4.3-1dbbd1ffc3-12a2a4fc6d.zip/node_modules/tar/ -> /nix/var/nix/b/0nr3ai0dc>
➤ YN0000: └ Completed in 4s 767ms
➤ YN0000: · Failed with errors in 18s 981ms
```

It does not on master.
Seems like it may be this issue: https://github.com/NixOS/nixpkgs/issues/525627
I'm looking into a fix
