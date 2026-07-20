From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nagiosPlugins.check_interfaces: fix compiler error
Date: Mon, 20 Jul 2026 17:40:55 +0000
Message-ID: <543918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543918
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nagiosPlugins.check_interfaces currently fails to build to a compiler error:
```
       last 25 log lines:
       >   741 |         bool errorflag = false;
       >       |         ^~~~
       > check_interfaces.c: In function 'fetch_interface_aliases':
       > check_interfaces.c:979:17: error: ISO C90 forbids mixed declarations and code [-Werror=declaration-after-statement]
       >   979 |                 int status;
       >       |                 ^~~
       > check_interfaces.c: In function 'fetch_interface_names':
       > check_interfaces.c:1105:17: error: ISO C90 forbids mixed declarations and code [-Werror=declaration-after-statement]
       >  1105 |                 int status = snmp_synch_response(snmp_session, pdu, &response);
       >       |                 ^~~
       > check_interfaces.c: In function 'parse_and_check_commandline':
       > check_interfaces.c:1205:9: error: ISO C90 forbids mixed declarations and code [-Werror=declaration-after-statement]
       >  1205 |         static struct option longopts[] = {{"aliases", no_argument, NULL, 'a'},
       >       |         ^~~~~~
       > check_interfaces.c:1353:9: error: ISO C90 forbids mixed declarations and code [-Werror=declaration-after-statement]
       >  1353 |         struct addrinfo *addr_list;
       >       |         ^~~~~~
       > check_interfaces.c:1375:9: error: ISO C90 forbids mixed declarations and code [-Werror=declaration-after-statement]
       >  1375 |         int status;
       >       |         ^~~
       > cc1: some warnings being treated as errors
       > make: *** [Makefile:421: utils.o] Error 1
       > make: *** Waiting for unfinished jobs....
       > cc1: some warnings being treated as errors
       > make: *** [Makefile:421: check_interfaces.o] Error 1
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543918
base-commit: 23447214421016318241b543a074e65905ee23e9
