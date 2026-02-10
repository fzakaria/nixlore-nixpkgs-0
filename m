From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Tue, 10 Feb 2026 17:14:32 +0000
Message-ID: <476183.c3879519076@nixpkgs.nixlore.dev>
In-Reply-To: <476183@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#issuecomment-3879519076
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some non-hermeticity issue, not sure if that's new or just turns out to show up on this PR in certain (FHS) environments
```console
$ bazel info
/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash: symbol lookup error: /usr/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE

$ readlink -f /usr/lib/libc.so.6 
/nix/store/75w23yfw5mh5wvj1f3j7vgfl3fvmwgyl-glibc-2.40-66/lib/libc.so.6
```
