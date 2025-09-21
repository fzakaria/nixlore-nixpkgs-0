From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Sun, 21 Sep 2025 15:27:48 +0000
Message-ID: <443122.c3316066913@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3316066913
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because it does not seem justifiably part of the version of the package

Yeah, nix-update seems to break when kernel version is part of version attr.

So I just switched to adding version to the name of the attribute (just like Python packages).

The reason we want something like kernel.version to be either part of version or name is: to know which kernel version we are building the module for during build time and from the outpath. 

```
nix-repl> python3Packages.yq.name
"python3.13-yq-3.4.3"

nix-repl> python3Packages.yq.version
"3.4.3"

nix-repl> python3Packages.yq.pname  
"yq"
```
