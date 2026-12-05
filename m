From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: freeswitch
Date: Sat, 05 Dec 2026 09:10:01 +0000
Message-ID: <597856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597856
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

```
at 20:01:10 ❯ nix shell 'github:nixos/nixpkgs/nixos-unstable#freeswitch' --command fish
error: Cannot build '/nix/store/khnywax2q1856pbiiajd2f6bng0czqvc-freeswitch-1.11.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/wzrv9c0w6f0g42ai07f8j42qarcrxnnq-freeswitch-1.11.1
       Last 25 log lines:
       >   CCLD     mod_fifo.la
       >   CCLD     libmodconference.la
       > make[4]: Leaving directory '/build/source/src/mod/applications/mod_fifo'
       >   CCLD     test/test_image
       >   CCLD     test/test_member
       >   CCLD     mod_dptools.la
       >   CCLD     mod_conference.la
       > make[4]: Leaving directory '/build/source/src/mod/applications/mod_dptools'
       > make[4]: Leaving directory '/build/source/src/mod/applications/mod_conference'
       >   CCLD     mod_commands.la
       >   CCLD     libmodcommands.la
       >   CCLD     test/test_mod_commands
       > make[4]: Leaving directory '/build/source/src/mod/applications/mod_commands'
       >   CXXLD    mod_lua.la
       >   CXXLD    mod_mariadb.la
       >   CXXLD    libluamod.la
       >   CCLD     test/test_mod_lua
       > make[4]: Leaving directory '/build/source/src/mod/databases/mod_mariadb'
       > make[4]: Leaving directory '/build/source/src/mod/languages/mod_lua'
       > make[3]: Leaving directory '/build/source/src/mod'
       > make[2]: *** [Makefile:632: all-recursive] Error 1
       > make[2]: Leaving directory '/build/source/src'
       > make[1]: *** [Makefile:3730: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:1451: all] Error 2
       For full logs, run:
         nix log /nix/store/khnywax2q1856pbiiajd2f6bng0czqvc-freeswitch-1.11.1.drv
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356084615

### Relevant log output

```console
conference_api.c: In function 'conference_api_dispatch':
conference_api.c:4275:84: warning: assignment discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 4275 |                                         if (!zstr(modified_cmdline) && (start_text = strstr(modified_cmdline, cmd))) {
      |                                                                                    ^
mod_commands.c: In function 'time_test_function':
mod_commands.c:864:16: warning: assignment discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
  864 |         if ((p = strchr(cmd, ' '))) {
      |                ^
mod_conference.c: In function 'conference_new':
mod_conference.c:3612:48: warning: assignment discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 3612 |         } else if (presence_id && (name_domain = strchr(presence_id, '@'))) {
      |                                                ^
mod_commands.c: In function 'expand_function':
mod_commands.c:1579:28: warning: assignment discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 1579 |                 if ((mycmd = strchr(p, ' ')) && *mycmd++) {
      |                            ^
mod_enum.c: In function 'add_result':
mod_enum.c:246:23: error: passing argument 1 of '__assert_single_arg' makes integer from pointer without a cast [-Wint-conversion]
  246 |         switch_assert(new_result);
      |                       ^~~~~~~~~~
      |                       |
      |                       enum_record_t * {aka struct enum_record *}
mod_enum.c:246:9: note: in expansion of macro 'switch_assert'
  246 |         switch_assert(new_result);
      |         ^~~~~~~~~~~~~
In file included from /nix/store/y8d186anr10c336dcr196qmaa43g8m0p-ldns-1.9.2-dev/include/ldns/util.h:19,
                 from /nix/store/y8d186anr10c336dcr196qmaa43g8m0p-ldns-1.9.2-dev/include/ldns/ldns.h:95:
/nix/store/7669nqi1z4wx0srfysq2zfwbk99rz7m4-glibc-2.44-57-dev/include/assert.h:114:35: note: expected 'signed char' but argument is of type 'enum_record_t *' {aka 'struct enum_record *'}
  114 | extern _Bool __assert_single_arg (_Bool);
      |                                   ^~~~~
mod_enum.c: In function 'ldns_lookup':
mod_enum.c:488:31: error: passing argument 1 of '__assert_single_arg' makes integer from pointer without a cast [-Wint-conversion]
  488 |                 switch_assert(res);
      |                               ^~~
      |                               |
      |                               ldns_resolver * {aka struct ldns_struct_resolver *}
mod_enum.c:488:17: note: in expansion of macro 'switch_assert'
  488 |                 switch_assert(res);
      |                 ^~~~~~~~~~~~~
/nix/store/7669nqi1z4wx0srfysq2zfwbk99rz7m4-glibc-2.44-57-dev/include/assert.h:114:35: note: expected 'signed char' but argument is of type 'ldns_resolver *' {aka 'struct ldns_struct_resolver *'}
  114 | extern _Bool __assert_single_arg (_Bool);
      |                                   ^~~~~
mod_enum.c: In function 'enum_function':
mod_enum.c:839:31: error: passing argument 1 of '__assert_single_arg' makes integer from pointer without a cast [-Wint-conversion]
  839 |                 switch_assert(dest);
      |                               ^~~~
      |                               |
      |                               char *
mod_enum.c:839:17: note: in expansion of macro 'switch_assert'
  839 |                 switch_assert(dest);
      |                 ^~~~~~~~~~~~~
/nix/store/7669nqi1z4wx0srfysq2zfwbk99rz7m4-glibc-2.44-57-dev/include/assert.h:114:35: note: expected 'signed char' but argument is of type 'char *'
  114 | extern _Bool __assert_single_arg (_Bool);
      |                                   ^~~~~
  CCLD     mod_g729.la
  CC       mod_expr_la-expreval.lo
  CCLD     mod_native_file.la
make[4]: *** [Makefile:739: mod_enum_la-mod_enum.lo] Error 1
make[4]: Leaving directory '/build/source/src/mod/applications/mod_enum'
  CCLD     mod_amr.la
mod_httapi.c: In function 'fetch_cache_data':
mod_httapi.c:2524:22: warning: assignment discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 2524 |         if ((use_url = strchr(url, '@'))) {
      |                      ^
mod_httapi.c:2525:35: warning: initialization discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 2525 |                 char *r, *q, *p = strstr(url, "://");
      |                                   ^~~~~~
make[3]: *** [Makefile:728: mod_enum-all] Error 1
```

### Additional context

I have a work around, not yet tested.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.05 (Yarara), 26.05.20261021.da6dc0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/79yk23h8x7vyv0z38xdjx46ddcj0nglv-source`

### Notify maintainers

@MikaelFangel 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597856
