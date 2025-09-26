From: "marwing" <marwing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rspamd
Date: Fri, 26 Sep 2025 23:51:07 +0000
Message-ID: <446483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446483
X-GitHub-Login: marwing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Checkout a nixpkgs revision after https://github.com/NixOS/nixpkgs/pull/443733 was merged like 5b751d1b50366c18fc5ef7faa82f5d4d2b75ef47 (current unstable-small at time of writing)
- try to build aarch64-linux rspamd (`nix build .#legacyPackages.aarch64-linux.rspamd`)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308300405

### Relevant log output
```console
[ 80%] Building CXX object src/CMakeFiles/rspamd-server.dir/libstat/backends/redis_backend.cxx.o
In file included from /nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/include/c++/14.3.0/bits/stl_algobase.h:64,
                 from /nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/include/c++/14.3.0/string:51,
                 from /nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/include/c++/14.3.0/stdexcept:39,
                 from /build/source/src/libutil/mem_pool.h:432,
                 from /build/source/src/libutil/addr.h:36,
                 from /build/source/src/libserver/http/http_context.h:22,
                 from /build/source/src/libserver/http/http_connection.h:27,
                 from /build/source/src/libserver/task.h:20,
                 from /build/source/src/libstat/stat_internal.h:20,
                 from /build/source/src/libstat/backends/cdb_backend.cxx:22:
/nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/include/c++/14.3.0/bits/stl_pair.h: In instantiation of 'constexpr std::pair<typename std::__strip_reference_wrapper<typename std::decay<_Tp>::type>::__type, typename std::__strip_reference_wrapper<typename std::decay<_Tp2>::type>::__type> std::make_pair(_T1&&, _T2&&) [with _T1 = float&; _T2 = float&; typename __strip_reference_wrapper<typename decay<_Tp>::type>::__type = float; typename decay<_Tp>::type = float; typename __strip_reference_wrapper<typename decay<_Tp2>::type>::__type = float; typename decay<_Tp2>::type = float]':
/build/source/src/libstat/backends/cdb_backend.cxx:202:25:   required from 'std::optional<std::pair<float, float> > rspamd::stat::cdb::cdb_get_key_as_float_pair(cdb*, T) [with T = long unsigned int]'
  202 |                         return std::make_pair(u.d.v1, u.d.v2);
      |                                ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
/build/source/src/libstat/backends/cdb_backend.cxx:257:46:   required from here
  257 |         auto maybe_value = cdb_get_key_as_float_pair(db.get(), tok->data);
      |                            ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~
/nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/include/c++/14.3.0/bits/stl_pair.h:1132:5: note: parameter passing for argument of type 'std::pair<float, float>' when C++17 is enabled changed to match C++14 in GCC 10.1
 1132 |     make_pair(_T1&& __x, _T2&& __y)
      |     ^~~~~~~~~
[ 80%] Building C object src/CMakeFiles/rspamd-server.dir/libstat/learn_cache/sqlite3_cache.c.o
/build/source/src/libstat/backends/redis_backend.cxx: In function 'int rspamd_redis_classified(lua_State*)':
/build/source/src/libstat/backends/redis_backend.cxx:1059:99: error: 'lua_objlen' was not declared in this scope; did you mean 'lua_rawlen'?
 1059 |                                                                         if (lua_istable(L, -1) && lua_objlen(L, -1) == 2) {
      |                                                                                                   ^~~~~~~~~~
      |                                                                                                   lua_rawlen
/build/source/src/libstat/backends/redis_backend.cxx:1137:83: error: 'lua_objlen' was not declared in this scope; did you mean 'lua_rawlen'?
 1137 |                                                         if (lua_istable(L, -1) && lua_objlen(L, -1) == 2) {
      |                                                                                   ^~~~~~~~~~
      |                                                                                   lua_rawlen
[ 80%] Building CXX object src/CMakeFiles/rspamd-server.dir/libstat/learn_cache/redis_cache.cxx.o
make[2]: *** [src/CMakeFiles/rspamd-server.dir/build.make:1944: src/CMakeFiles/rspamd-server.dir/libstat/backends/redis_backend.cxx.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1899: src/CMakeFiles/rspamd-server.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), 25.11.20250920.2e89463`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/i408bnsxkabq69jnjz1270zhi3pkrzw8-source`

### Notify maintainers

@avnik @fpletz @globin @nlewo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446483
