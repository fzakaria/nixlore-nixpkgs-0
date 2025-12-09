From: "Suzu-lab" <Suzu-lab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp
Date: Tue, 09 Dec 2025 01:48:32 +0000
Message-ID: <465600.c3629833762@nixpkgs.nixlore.dev>
In-Reply-To: <465600@nixpkgs.nixlore.dev>
References: <465600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465600#issuecomment-3629833762
X-GitHub-Login: Suzu-lab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm same is happening to me on unstable after trying to update.

It seems it is trying to download 12.7, but it stumbles in a mismatched hash:

```
floorp-linux-x86_64.tar.xz> trying https://github.com/Floorp-Projects/Floorp/releases/download/v12.7.0/floorp-linux-x86_64.tar.xz
error: hash mismatch in fixed-output derivation '/nix/store/c5p6a9b83janb38dzr8wqh375m953iv1-floorp-linux-x86_64.tar.xz.drv':
         specified: sha256-jpfLrHCQzDc062POI+aUlaAIDciBxhI7GzsYvHtt72I=
            got:    sha256-feIRCZuyB8xwUoI1FMWJQ6yupgC2aAavADQ9mrk0zMM=
```


I'm using flakes. Already tried deleting my flake.lock file and running nix flake update, tried cleaning up my store with collect-garbage -d, but no go.

By what I understand in the error, it's not a hash mismatch when downloading it, it's a hash mismatch when trying to build the package, so unfortunately I have no idea how to solve it in my case.
