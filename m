From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebuff: 1.0.451 -> 1.0.473
Date: Sun, 17 Aug 2025 22:49:44 +0000
Message-ID: <433890.c3194703120@nixpkgs.nixlore.dev>
In-Reply-To: <433890@nixpkgs.nixlore.dev>
References: <433890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433890#issuecomment-3194703120
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the package itself is fine, I don't think this actually works on nixos since it's downloading random binaries at runtime, consider fixing or dropping the package:

```
❯ /nix/store/ymvrw9nq8gjn0k2qiz64ln0p769bsg26-codebuff-1.0.467/bin/codebuff
Download complete! Starting Codebuff...
node:events:496
      throw er; // Unhandled 'error' event
      ^

Error: spawn /home/nickcao/.config/manicode/codebuff ENOENT
    at ChildProcess._handle.onexit (node:internal/child_process:285:19)
    at onErrorNT (node:internal/child_process:483:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
Emitted 'error' event on ChildProcess instance at:
    at ChildProcess._handle.onexit (node:internal/child_process:291:12)
    at onErrorNT (node:internal/child_process:483:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
  errno: -2,
  code: 'ENOENT',
  syscall: 'spawn /home/nickcao/.config/manicode/codebuff',
  path: '/home/nickcao/.config/manicode/codebuff',
  spawnargs: []
}

Node.js v22.17.0
```
