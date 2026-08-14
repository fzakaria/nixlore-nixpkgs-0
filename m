From: "jovarela" <jovarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microcode-intel: Regression: Instant reboot on Core Ultra (Meteor Lake) with microcode 20260811 (rev 0x2a)
Date: Fri, 14 Aug 2026 09:18:06 +0000
Message-ID: <552588.c5291637645@nixpkgs.nixlore.dev>
In-Reply-To: <552588@nixpkgs.nixlore.dev>
References: <552588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552588#issuecomment-5291637645
X-GitHub-Login: jovarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like yesterday intel pushed a fix for the regression, after applying it as overlay it works for me... so, after microcode-intel is triggered again to be updated from the upstream the problem will be solved. ;-) 

```
    nixpkgs.overlays = lib.mkIf config.hardware.cpu.intel.updateMicrocode [
        (final: prev: {
          microcode-intel = builtins.trace "Applying overlay: microcode-intel override to microcode-20260812" (
            prev.microcode-intel.overrideAttrs (oldAttrs: rec {
              version = "20260812";
              src = oldAttrs.src.override {
                tag = "microcode-${version}";
                hash = "sha256-Rw40SNaVSnGenRIkuspVzsFXt17GxPUTsRP86aMI4RM=";
              };
            })
          );
        })
      ];
```
