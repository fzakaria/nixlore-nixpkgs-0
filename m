From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.15.29 -> 1.0.10
Date: Sun, 02 Nov 2025 12:37:04 +0000
Message-ID: <457565.c3477928505@nixpkgs.nixlore.dev>
In-Reply-To: <457565@nixpkgs.nixlore.dev>
References: <457565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457565#issuecomment-3477928505
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does start on `aarch64-darwin` for me as well. 

So, this seems to be a linux problem.

> It does not on `x86_64-linux`. I also did not have `bun` installed separately; I did now for testing and it still points to 1.3.0, however.

Makes sense, the binary shouldn't have any runtime dependencies on `bun` 🙈 . I'm currently, not able to test on a Linux system. If you don't mind, could you check if this is the issue:

```nix
  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
```

`autoPatchelfHook` doesn't work well with `bun build`. See https://github.com/oven-sh/bun/issues/4103 - I forgot about that 🙄 .
