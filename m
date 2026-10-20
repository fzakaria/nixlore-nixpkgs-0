From: "TPi-Home" <TPi-Home@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia: split patchelf invocations
Date: Tue, 20 Oct 2026 18:20:53 +0000
Message-ID: <576397.c6298010755@nixpkgs.nixlore.dev>
In-Reply-To: <576397@nixpkgs.nixlore.dev>
References: <576397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576397#issuecomment-6298010755
X-GitHub-Login: TPi-Home
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I tested this against upstream Patchelf `master` at `3e996db`, which includes [[PR #672](https://github.com/NixOS/patchelf/pull/672)](https://github.com/NixOS/patchelf/pull/672).

Both tests used the same original `nvidia-smi` binary, interpreter, and RPATH, applied in a single Patchelf invocation.

```
=== old: patch exit 0 ===
Segmentation fault (core dumped)
Run exit: 139

=== new: patch exit 0 ===
GPU 0: NVIDIA GeForce RTX 3080
Run exit: 0
```

So it looks like the upstream fix resolves this particular issue. Given the rebuild concerns around updating Patchelf, the change in this PR could still serve as a temporary workaround for Nvidia until the updated Patchelf can be brought into NixOS.
