From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-ocl: fails to build due to src download being unavailable
Date: Mon, 02 Mar 2026 10:08:17 +0000
Message-ID: <473244.c3983391703@nixpkgs.nixlore.dev>
In-Reply-To: <473244@nixpkgs.nixlore.dev>
References: <473244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473244#issuecomment-3983391703
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, any access to https://web.archive.org/ currently triggers nginx error "429 Too Many Requests"
As a workaround, I ran following bash shell commands instead in NixOS unstable in order to get SRB5.0_linux64.zip
For your info: I use the Determinate nix version of nix.
Maybe someone should improve the intel-ocl nix package to replace  https://web.archive.org/web/20190526190814/http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip with https://github.com/gnull/intel-ocl/releases/download/5.0-63503/SRB5.0_linux64.zip  ?
See https://github.com/NixOS/nixpkgs/blob/d5c4d72d2a15186c2791cd96739e28436c9adbf3/pkgs/by-name/in/intel-ocl/package.nix#L20

```
cd /tmp
wget https://github.com/gnull/intel-ocl/releases/download/5.0-63503/SRB5.0_linux64.zip
nix store add-file --hash-algo sha256 ./SRB5.0_linux64.zip
```

These commands work, but because the intel-ocl nix package still refers to the old URLs and because the hashes apparently don't match, the best remaining solution is to update the URL in the intel-ocl nix package, in my humble opinion.
