From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.124.2 -> 1.125.0
Date: Tue, 23 Jun 2026 19:11:10 +0000
Message-ID: <534610.c4782588904@nixpkgs.nixlore.dev>
In-Reply-To: <534610@nixpkgs.nixlore.dev>
References: <534610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534610#issuecomment-4782588904
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks and welcome! You need to update the hashes for all platforms when bumping the version. You might also need to update some `rev` revision ID for supporting packages.

There's an update script to do that:
```sh
cd nixpkgs
# <<< Create a new branch in git or jujutsu
nix-shell maintainers/scripts/update.nix  --argstr package vscode
```
This may take a while as the script has to download each of the platform binaries to calculate the hash. Then you need to build, test, fix, repeat as usual.
