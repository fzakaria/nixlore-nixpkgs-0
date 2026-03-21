From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolercontrol: 3.1.1 -> 4.1.0
Date: Sat, 21 Mar 2026 14:04:06 +0000
Message-ID: <500680.c4103406157@nixpkgs.nixlore.dev>
In-Reply-To: <500680@nixpkgs.nixlore.dev>
References: <500680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500680#issuecomment-4103406157
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @OPNA2608, 

thanks for this! This looks good so far. I don't know if you're up for updating this PR or not, but I just pushed the 4.1.0 release. 🙈 

One of the changes for 4.1.0 was to clean up some dependencies, and pci-id-parser is one of them. We have our own implementation, so the patch location will change to:  https://gitlab.com/coolercontrol/coolercontrol/-/blob/main/coolercontrold/daemon/src/repositories/hwmon/pci_ids.rs?ref_type=heads#L31

There's no Rust magic for `@hwdata@` substitution that I know of either, it's just an in-built placeholder that we've also used. If there's a better way to do this upstream, just let me know.

Another point I'm not sure of in Nix: with 4.0.0 we have our own sensors-detect-esk enhanced implementation for super I/O chips, particularly to help with newer motherboard kernel module detection and loading. You'll see it near the top of the startup logs like so:
```
cc_detect] Starting Super-I/O hardware detection
```
It's a soft failure should it fail, but tries to access `/dev/port` to check for known chips and can runs commands. 
If it doesn't work it's not a big deal right now, and I'm honestly not sure how NixOS handles things like out-of-tree kernel modules for newer boards, if at all.
