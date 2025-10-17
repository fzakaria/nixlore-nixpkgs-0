From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {libubox,ustream-ssl,ubus,uci,uclient,ucode,uqmi,udebug}: upgrade, fix build with cmake 4
Date: Fri, 17 Oct 2025 18:32:42 +0000
Message-ID: <452993.c3416658651@nixpkgs.nixlore.dev>
In-Reply-To: <452993@nixpkgs.nixlore.dev>
References: <452993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452993#issuecomment-3416658651
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`netifd` is not as simple as a source update, I'm getting weird header errors after the update.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452993`
Commit: `a7754ab65da04f70a03ed615fa50ee7078423dce`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- libubox-mbedtls
- ustream-ssl-mbedtls

  :x: 1 package failed to build:

- netifd

  :white_check_mark: 10 packages built:

- libubox
- libubox-nossl
- libubox-wolfssl
- ubus
- uci
- uclient
- udebug
- uqmi
- ustream-ssl
- ustream-ssl-wolfssl

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- libubox-mbedtls
- ustream-ssl-mbedtls

  :white_check_mark: 11 packages built:

- libubox
- libubox-nossl
- libubox-wolfssl
- ubus
- uci
- uclient
- ucode
- udebug
- uqmi
- ustream-ssl
- ustream-ssl-wolfssl

---

Error logs: `aarch64-linux`

netifd
<pre>unpacking source archive /nix/store/6nafcwwshv47vdfqvvzmbvl798bramp7-netifd-02bc2e1
source root is netifd-02bc2e1
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/share/doc/netifd -DCMAKE_INSTALL_INFODIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/include -DCMAKE_INSTALL_SBINDIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/h0zpb0ych20196f49rgw40vl2b9vz34f-netifd-unstable-2023-11-27
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
