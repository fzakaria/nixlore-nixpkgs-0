From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keystone: fix build with cmake 4 & gcc15
Date: Fri, 10 Oct 2025 20:51:09 +0000
Message-ID: <450265.c3392278846@nixpkgs.nixlore.dev>
In-Reply-To: <450265@nixpkgs.nixlore.dev>
References: <450265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450265#issuecomment-3392278846
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build errors on darwin seem to be caused by issues with the sandbox in other packages, based on these lines in the log:
- x86_64-darwin:
```
error: derivation '/nix/store/04nmknfyw1mjr8kyn9b35hc99ccz6rb5-CLPS2C-Compiler-1.0.1.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```
- aarch64-darwin:
```
error: derivation '/nix/store/n6azv6a3ih408illpw6b04vw792ha6k7-dotnet-stage0-vmr-8.0.20.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```
It looks like all builds are aborted once this occurs, which then results in `nixpkgs-review` reporting them as failed.
