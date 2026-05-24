From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 25 -> 27
Date: Sun, 24 May 2026 20:43:07 +0000
Message-ID: <503803.rc3295275654@nixpkgs.nixlore.dev>
In-Reply-To: <503803.rc3295251618@nixpkgs.nixlore.dev>
References: <503803@nixpkgs.nixlore.dev> <503803.rc3295251618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3295275654
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -23,29 +25,42 @@
> [...]
> +  version = "27";
>  
>    src = fetchFromGitHub {
>      owner = "OpenVPN";
>      repo = "openvpn3-linux";
>      tag = "v${version}";
> -    hash = "sha256-Fme8OT49h2nZw5ypyeKdHlqv2Hk92LW2KVisd0jC66s=";
> +    hash = "sha256-H+QF0Z1IUKx2U0+V7KHaAd/AKbuJEKLIwqyK2srD8DM=";

Huh, that's interesting since `nix build`ing on my local x86_64 machine builds successfully:

```bash
$ gh pr checkout 503803
remote: Enumerating objects: 67, done.
remote: Counting objects: 100% (48/48), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 7 (delta 6), reused 3 (delta 2), pack-reused 0 (from 0)
Unpacking objects: 100% (7/7), 1.26 KiB | 51.00 KiB/s, done.
From github.com:NixOS/nixpkgs
 * [new ref]                   refs/pull/503803/head -> pkgs/openvpn3/update
Updating files: 100% (10862/10862), done.
Switched to branch 'pkgs/openvpn3/update'

$ nix build .#openvpn3

$ ./result/bin/openvpn3 version
openvpn3-linux v27 (openvpn3)
OpenVPN core 3.git:unknown:unknown linux x86_64 64-bit
Copyright (C) 2012- OpenVPN Inc. All rights reserved.
```
