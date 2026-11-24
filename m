From: "robbevp" <robbevp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] mongodb: 7.0.45 -> 7.0.48
Date: Tue, 24 Nov 2026 10:41:22 +0000
Message-ID: <589575.c7129113335@nixpkgs.nixlore.dev>
In-Reply-To: <589575@nixpkgs.nixlore.dev>
References: <589575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589575#issuecomment-7129113335
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@f2k1de Does this work for you in 26.05? I can't compile this (both for this PR and on the current state of 26.05)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589575`
Commit: `790c05f18541d11a9fb8c146d140c05dff304051`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- mongodb (mongodb-7_0)

---

mongodb
<pre>src/mongo/util/aligned.h:170:88: note: its value can vary between compiler versions or with different ‘-mtune’ or ‘-mcpu’ flags
src/mongo/util/aligned.h:170:88: note: if this use is part of a public ABI, change it to instead use a constant variable you define
src/mongo/util/aligned.h:170:88: note: the default value for the current CPU tuning is 64 bytes
src/mongo/util/aligned.h:170:88: note: you can stabilize this value with ‘--param hardware_destructive_interference_size=64’, or disable this warning with ‘8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Winterference-size-Wno-interference-size8;;’
src/mongo/util/aligned.h:170:99: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  170 |             aligned_detail::roundUpByStep&lt;stdx::hardware_destructive_interference_size&gt;(sizeof(T))&gt;;
      |                                                                                                   ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  205 |                                        stdx::hardware_constructive_interference_size&gt;;
      |                                                                                     ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
Generating library build/nixos/mongo/db/update/libupdate_nodes.a
Skipping ranlib for thin archive build/nixos/mongo/db/update/libupdate_nodes.a
Linking build/nixos/mongo/s/mongos
Linking build/nixos/mongo/db/mongod
/nix/store/7npg499d1xbb604shcwfzvx7gv3s1mcp-binutils-wrapper-2.46/bin/ld: line 285: 13844 Killed                     /nix/store/3zv0slhf2ppzi3c26152d14mac395ga4-binutils-2.46/bin/ld ${extraBefore+&quot;${extraBefore[@]}&quot;} ${params+&quot;${params[@]}&quot;} ${extraAfter+&quot;${extraAfter[@]}&quot;}
collect2: error: ld returned 137 exit status
scons: *** [build/nixos/mongo/db/mongod] Error 1
scons: building terminated because of errors.
build/nixos/mongo/db/mongod failed: Error 1</pre>
