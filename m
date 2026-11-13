From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revdiff: init at 1.15.0
Date: Fri, 13 Nov 2026 13:45:23 +0000
Message-ID: <587682.c6854732706@nixpkgs.nixlore.dev>
In-Reply-To: <587682@nixpkgs.nixlore.dev>
References: <587682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587682#issuecomment-6854732706
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.5) 2.34.8`
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`
```

```console
$ nix run --impure --print-build-logs --refresh 'github:NixOS/nixpkgs?ref=pull/587682/head#revdiff' -- --version
revdiff> Using versionCheckHook
revdiff> Running phase: unpackPhase
revdiff> unpacking source archive /nix/store/xyxvp6rhxfjf3rzw7djbr1lrs4xrzqs2-source
revdiff> source root is source
revdiff> Running phase: patchPhase
revdiff> Running phase: updateAutotoolsGnuConfigScriptsPhase
revdiff> Running phase: configurePhase
revdiff> Running phase: buildPhase
revdiff> Building subPackage ./app
revdiff> Running phase: checkPhase
revdiff> Initialized empty Git repository in /nix/var/nix/builds/nix-59119-569456152/source/.git/
revdiff> ok     github.com/umputun/revdiff/app  0.665s
revdiff> Running phase: installPhase
revdiff> Running phase: fixupPhase
revdiff> checking for references to /nix/var/nix/builds/nix-59119-569456152/ in /nix/store/jf9lp1myf01pplda7w24mdf7x8v5qx63-revdiff-0.15.0...
revdiff> patching script interpreter paths in /nix/store/jf9lp1myf01pplda7w24mdf7x8v5qx63-revdiff-0.15.0
revdiff> stripping (with command strip and flags -S) in /nix/store/jf9lp1myf01pplda7w24mdf7x8v5qx63-revdiff-0.15.0/bin
revdiff> Running phase: installCheckPhase
revdiff> Executing versionCheckPhase
revdiff> Successfully managed to find version 0.15.0 in the output of the command /nix/store/jf9lp1myf01pplda7w24mdf7x8v5qx63-revdiff-0.15.0/bin/revdiff --version
revdiff> version: 0.15.0
revdiff> Finished versionCheckPhase
revdiff> no Makefile or custom installCheckPhase, doing nothing
version: 0.15.0
```
