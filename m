From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 10:54:10 +0000
Message-ID: <425977.c3089059573@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3089059573
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > not possible to rewrite ld-linux-x86 using just LD_LIBRARY_PATH=.
> 
> LD_LIBRARY_PATH is what ld-linux uses to find dynamic libraries, once the linker itself is launched. Unfortunately, the executables have a fixed path to the dynamic linker.
> 
> It is pretty normal to have _multiple_ dynamic linkers on NixOS installed, and used by running applications (think A/B updates but you can run stuff from both sides in parallel), so there is no global dynamic linker (inside buildFHSEnv there is a linker in /lib but it's namespaced thus local to this special env, there can be multiple such envs running in parallel with different linkers).
> 
> > One guy said he created a package of the program for NixOs but ideally it would be one zip archive for several distros.
> 
> Most probably he fetches your archive and patches paths so that everything is found, so code-wise it's what you expect to be run!
> 
> > Code snippet
> 
> Rather
> 
> ```
> #!/usr/bin/env bash
> cd "$(dirname "$0")"
> LD_LIBRARY_PATH="$(readlink -f .)"
> ./ld-linux-x86-64.so.2 ./program -arg1
> ```
> 
> In principle you can even do
> 
> ```
> #!/usr/bin/env bash
> dir="$(dirname "$0")"
> LD_LIBRARY_PATH="$(readlink -f "$dir")"
> "$dir"/ld-linux-x86-64.so.2 "$dir"/program -arg1
> ```
> 
> then the current directory is preserved (and the program could use it as initial location for file open dialogs or something).
> 
> In a sense, this script doesn't even go against the spirit of NixOS too much: you do make sure that all the dependencies are known, they are just vendored.

https://ipfs.io/ipns/k51qzi5uqu5dldod6robuflgitvj276br0xye3adipm3kc0bh17hfiv1e0hnp4/AntiTor_linux_1.8.1.zip

By running AntiTor.sh it should run Tor with all portable dependencies but for some reason it didn't find one of them or more
