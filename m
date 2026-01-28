From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several vscode extensions missing architecture-specific handling
Date: Wed, 28 Jan 2026 23:15:09 +0000
Message-ID: <477368.c3814417163@nixpkgs.nixlore.dev>
In-Reply-To: <477368@nixpkgs.nixlore.dev>
References: <477368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477368#issuecomment-3814417163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have seen [#477331](https://github.com/NixOS/nixpkgs/issues/477331) and it seem there you simply switch the `.exe` with a compatible binary. 

I think this "you" has nothing to do with me; it replaced the binary that couldn't run, but there's more to consider.

> Do you have any examples for the plattform specific fetching for the `.vsix` files?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix

If are using jq to replace the default path, should delete the original binary files, as they won't be used.

If want to continue using only one hash, should delete the binary file before calculating the hash. The code in vscode-utils should need some modifications to do this.
