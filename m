From: "vac-kam" <vac-kam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Mon, 08 Jun 2026 12:11:18 +0000
Message-ID: <498572.c4648835985@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4648835985
X-GitHub-Login: vac-kam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nytelife26
I tried to test it on `aarch64-darwin`. I'm writing this from a manual installation of Helium so I'd assume it should work, however - it doesn't. My guess is the package just needs to declare `aarch64-darwin` support?

```
❯ nix build "github:Nytelife26/nixpkgs/helium/init#helium"
error:
       … in the condition of the assert statement
         at «github:Nytelife26/nixpkgs/b6f048d8fc768d4ca57bc3cec0a4551e3b5c2b92»/lib/customisation.nix:428:9:
          427|       drvPath =
          428|         assert condition;
             |         ^
          429|         drv.drvPath;

       … while evaluating the attribute 'handled'
         at «github:Nytelife26/nixpkgs/b6f048d8fc768d4ca57bc3cec0a4551e3b5c2b92»/pkgs/stdenv/generic/check-meta.nix:706:9:
          705|         valid = "no";
          706|         handled = handle {
             |         ^
          707|           inherit attrs meta;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'helium-148.0.7778.178' in /nix/store/3lpfk6cksc4appvms1hr6pkbjskrw0i1-source/pkgs/applications/networking/browsers/chromium/variants/meta.nix:39 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "arc-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "sh4-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
         
         ...

```

Disclaimer: I'm not tryna be entitled or anything. Just feedback in case you wanna bother making it work :] In case you do, I'm down to be a test subject to your efforts.
