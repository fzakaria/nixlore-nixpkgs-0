From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: add {pre,post}Fetch hooks
Date: Tue, 16 Dec 2025 22:28:42 +0000
Message-ID: <469215.c3662695743@nixpkgs.nixlore.dev>
In-Reply-To: <469215@nixpkgs.nixlore.dev>
References: <469215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469215#issuecomment-3662695743
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron sure, but that would be a lot of work for what I want to do right now since I don’t know what the fetcher tests look like… for patterns:

Git: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/builder.sh#L11
Pijul: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchpijul/default.nix#L41

Also I did catch lacking `inherit` writing this “test”.

```nix
let
  pkgs = import ./default.nix { };
in
pkgs.fetchdarcs {
  url = "https://smeder.ee/~toastal/test-delete.darcs";
  rev = "0.1";
  hash = "";
  preFetch = ''echo "--- PREFETCH ---"'';
  postFetch = ''echo "--- POSTFETCH ---"; exit 1'';
}
```

```console
$ nix-build x.nix
this derivation will be built:
  /nix/store/n2smf5ra7gjyxkljl2pz1xwcaacmsk2z-fetchdarcs.drv
building '/nix/store/n2smf5ra7gjyxkljl2pz1xwcaacmsk2z-fetchdarcs.drv' on 'ssh://olisbokollix-builder'...
copying 0 paths...
--- PREFETCH ---
Trying to clone https://smeder.ee/~toastal/test-delete.darcs (tag 0.1) into /nix/store/rnn603f579yacz14fjcnmbi349f0p4m4-fetchdarcs …
Going to specified version...
Unapplying 5 patches
Finished cloning.
--- POSTFETCH ---
error: build of '/nix/store/n2smf5ra7gjyxkljl2pz1xwcaacmsk2z-fetchdarcs.drv' on 'ssh://olisbokollix-builder' failed: Cannot build '/nix/store/n2smf5ra7gjyxkljl2pz1xwcaacmsk2z-fetchdarcs.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rnn603f579yacz14fjcnmbi349f0p4m4-fetchdarcs
       Last 6 log lines:
       > --- PREFETCH ---
       > Trying to clone https://smeder.ee/~toastal/test-delete.darcs (tag 0.1) into /nix/store/rnn603f579yacz14fjcnmbi349f0p4m4-fetchdarcs …
       > Going to specified version...
       > Unapplying 5 patches
       > Finished cloning.
       > --- POSTFETCH ---
       For full logs, run:
         nix log /nix/store/n2smf5ra7gjyxkljl2pz1xwcaacmsk2z-fetchdarcs.drv
error: Cannot build '/nix/store/n2smf5ra7gjyxkljl2pz1xwcaacmsk2z-fetchdarcs.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rnn603f579yacz14fjcnmbi349f0p4m4-fetchdarcs
       Last 6 log lines:
       > --- PREFETCH ---
       > Trying to clone https://smeder.ee/~toastal/test-delete.darcs (tag 0.1) into /nix/store/rnn603f579yacz14fjcnmbi349f0p4m4-fetchdarcs …
       > Going to specified version...
       > Unapplying 5 patches
       > Finished cloning.
       > --- POSTFETCH ---
       For full logs, run:
         nix log /nix/store/n2smf5ra7gjyxkljl2pz1xwcaacmsk2z-fetchdarcs.drv
```
