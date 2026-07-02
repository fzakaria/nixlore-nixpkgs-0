From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmstudio: fails to build on aarch64-darwin
Date: Thu, 02 Jul 2026 17:14:08 +0000
Message-ID: <537765.c4868522967@nixpkgs.nixlore.dev>
In-Reply-To: <537765@nixpkgs.nixlore.dev>
References: <537765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537765#issuecomment-4868522967
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, still fails:

```log
nix log /nix/store/5vgn5ryw2w5lmxp6iknsqz60ajvxxg2i-lmstudio-0.4.16-2.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/407h184k3cdasmn94152r02r691zfl67-LM-Studio-0.4.16-2-arm64.dmg
Creating temp directory
Mounting DMG file into "/tmp/nix-VD9t6kVGJa"
/nix/store/2di2pwl630hsjlhn517wj4wz6sniwm1m-stdenv-darwin/setup: line 278: /usr/bin/hdiutil: Operation not permitted
Copying extracted content into "sourceRoot"
cp: cannot stat '/tmp/nix-VD9t6kVGJa/LM Studio.app': No such file or directory
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/407h184k3cdasmn94152r02r691zfl67-LM-Studio-0.4.16-2-arm64.dmg
Ejecting temp directory
/nix/store/2di2pwl630hsjlhn517wj4wz6sniwm1m-stdenv-darwin/setup: line 271: /usr/bin/hdiutil: Operation not permitted
```

Something to do with `/usr/bin/hdiutil` and sandboxing?
