From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: fix build by pinning nodejs to v22
Date: Wed, 31 Dec 2025 00:37:35 +0000
Message-ID: <475393.c3700930172@nixpkgs.nixlore.dev>
In-Reply-To: <475393@nixpkgs.nixlore.dev>
References: <475393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475393#issuecomment-3700930172
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @taranarmo can you share build logs for x86 darwin ? maybe an easy fix

In this case some dependency failed, seems unrelated, for some reason it started to build some libc-related dependency
```
       > Warning: supplying the --target x86_64-apple-macos != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       > ld: warning: changing Mac Catalyst minOS version from 13.1 to 17.0
       > ld: -sdk_version may not be used for zippered binaries
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       > ninja: build stopped: subcommand failed.
```

@kirillrdy BTW recently update of `qwen-code` broke and I can't fix it myself due to lack of knowledge of npm cache stuff, you seem to know better so if you could take a look I'd appreciate it.
https://nixpkgs-update-logs.nix-community.org/qwen-code/2025-12-29.log
