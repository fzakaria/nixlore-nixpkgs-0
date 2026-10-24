From: "fuyuka-nix" <fuyuka-nix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pmbootstrap: can't find envkernel.sh
Date: Sat, 24 Oct 2026 16:02:19 +0000
Message-ID: <497134.c6386376245@nixpkgs.nixlore.dev>
In-Reply-To: <497134@nixpkgs.nixlore.dev>
References: <497134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497134#issuecomment-6386376245
X-GitHub-Login: fuyuka-nix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to use envkernel.sh myself using an overrideAttrs

```zsh
foxnix@T14-4:~/Desktop/a23/sm6225/linux-v.7.2.1/ > source pmhelper-envkernelsh
Initializing Alpine chroot (details: 'pmbootstrap log')
doas (foxnix@T14-4) password: 
WARNING: opening /mnt/pmbootstrap/packages/edge/x86_64/APKINDEX.tar.gz: No such file or directory
doas (foxnix@T14-4) password: 
doas (foxnix@T14-4) password: 
pmbootstrap envkernel.sh activated successfully.
 * kernel source:  /home/foxnix/Desktop/a23/sm6225/linux-v.7.2.1
 * output folder:  /home/foxnix/Desktop/a23/sm6225/linux-v.7.2.1/.output
 * architecture:   arm64 (samsung-a23 is aarch64)
 * cross compile:  none
 * aliases: make, kernelroot, run-script (see 'type make' etc.)
 * run 'deactivate' to revert all env changes
[envkernel] foxnix@T14-4:~/Desktop/a23/sm6225/linux-v.7.2.1/ > 
```
I have not tested it enough, but it seems promising for a cheap fix

The overrideAttrs in question:
```nix
(prev: final: {
        # ...
        pmbootstrap = final.pmbootstrap.overrideAttrs ( finalAttrs: prevAttrs: rec {
          version = "3.12.1";
          src = final.fetchFromGitLab {
            owner = "postmarketOS";
            repo = "pmbootstrap";
            tag = version;
            hash = "sha256-1esDcRY9CbdvgvAyy/X4HI2F4GG0P/ddbhuNtC3etcM=";
            domain = "gitlab.postmarketos.org";
          };
          postInstall = ''
            install -Dm755 helpers/envkernel.sh "$out/bin/pmhelper-envkernelsh"
          '';
        });
      })
```
It is definitely sketchy, and would not want that to be a final solution, but I think it's an starting point and a temporal manual solution.
