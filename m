From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.4.26 -> 0.5.6
Date: Sat, 16 Aug 2025 12:16:51 +0000
Message-ID: <434199.c3193631814@nixpkgs.nixlore.dev>
In-Reply-To: <434199@nixpkgs.nixlore.dev>
References: <434199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434199#issuecomment-3193631814
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! I was wondering how you were updating the node modules and go vendor hashes for all systems? I'm rather new to this and haven't figured out a good way to do it yet.
>
> Also thanks! I was trying to do this over in the other PR but I couldn't tell if the issues were my fault...

If a package exposes `passthru.updateScript`, you can run:
```
nix-shell maintainers/scripts/update.nix --argstr package <package>
```
That executes the package's update script, fetches the newest release, and updates the relevant hashes in the derivation. However, since `opencode.node_modules` has system-specific hashes, the update script will not automatically update those — you need to rebuild `opencode.node_modules` for each target system to obtain the new hashes.

I usually do this for every target system with:
```
nix-build -A opencode.node_modules --system <system>
```
We expect that when a standardized build method for bun modules is implemented (see #376299), the per-system hash updates can be automated and manual edits will no longer be required.
