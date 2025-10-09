From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bpftrace
Date: Thu, 09 Oct 2025 21:23:37 +0000
Message-ID: <450444.c3387535178@nixpkgs.nixlore.dev>
In-Reply-To: <450444@nixpkgs.nixlore.dev>
References: <450444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450444#issuecomment-3387535178
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh.. except that it fails nixosTests.bpf...
```
vm-test-run-bpf> machine: must succeed: bpftrace -e 'tracepoint:syscalls:sys_enter_* { print(probe); exit() }'
vm-test-run-bpf> machine # definitions.h:1928:33: error: field has incomplete type 'const enum landlock_rule_type'
vm-test-run-bpf> machine # definitions.h:1928:14: note: forward declaration of 'enum landlock_rule_type'
vm-test-run-bpf> machine # Clang parse error
```
That might have been a clang version issue but it's the same error with clang 19 or clang 21, so I guess we should pin the llvm version for bcc/bpftrace until figured out

I'll open an issue upstream :/
