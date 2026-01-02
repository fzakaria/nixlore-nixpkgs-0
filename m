From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] daemonize: fix build
Date: Fri, 02 Jan 2026 22:44:36 +0000
Message-ID: <476400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476400
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include PR https://github.com/bmc/daemonize/pull/39

It fixes `daemonize` after GCC update to 15.

In `master` and `nixpkgs-unstable` the package fails to build:
```
$ nix build .#daemonize                                                                                                                                                  
error: Cannot build '/nix/store/8m0xjz1hpc9fgqzas4dyd5dh5aly6zpi-daemonize-1.7.8.drv'.                                                                                                        
       Reason: builder failed with exit code 2.                                                                                                                                               
       Output paths:                                                                                                                                                                          
         /nix/store/ccnf5lgi8ai08b8a94kyqq3al7bng3fp-daemonize-1.7.8                                                                                                                          
       Last 25 log lines:                                                                      
       > getopt.c:52:16: error: too many arguments to function 'write'; expected 0, have 3     
       >    52 |         (void) write(2, s, (unsigned)strlen(s));\                             
       >       |                ^~~~~ ~                                                                                                                                                       
       > getopt.c:89:25: note: in expansion of macro 'ERR'                                     
       >    89 |                         ERR(": option requires an argument -- ", c);          
       >       |                         ^~~                                                   
       > getopt.c:48:20: note: declared here                                                   
       >    48 |         extern int write();\                                                  
       >       |                    ^~~~~                                                                                                                                                     
       > getopt.c:89:25: note: in expansion of macro 'ERR'                                     
       >    89 |                         ERR(": option requires an argument -- ", c);                                                                                                         
       >       |                         ^~~                                                   
       > getopt.c:53:16: error: too many arguments to function 'write'; expected 0, have 3                                                                                                    
       >    53 |         (void) write(2, errbuf, 2);}                                                                                                                                         
       >       |                ^~~~~ ~                                                                                                                                                       
       > getopt.c:89:25: note: in expansion of macro 'ERR'                                                                                                                                    
       >    89 |                         ERR(": option requires an argument -- ", c);          
       >       |                         ^~~                                                   
       > getopt.c:48:20: note: declared here                                                                                                                                                  
       >    48 |         extern int write();\                                                  
       >       |                    ^~~~~
       > getopt.c:89:25: note: in expansion of macro 'ERR'
       >    89 |                         ERR(": option requires an argument -- ", c);
       >       |                         ^~~
       > make: *** [Makefile:22: getopt.o] Error 1
       For full logs, run:
         nix log /nix/store/8m0xjz1hpc9fgqzas4dyd5dh5aly6zpi-daemonize-1.7.8.drv
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476400
base-commit: e19d29661482f5386f59cde3b24cfce2c477ef0d
