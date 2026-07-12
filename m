From: "gregorywaynepower" <gregorywaynepower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdal-2.9.3
Date: Sun, 12 Jul 2026 16:04:50 +0000
Message-ID: <541085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541085
X-GitHub-Login: gregorywaynepower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`pdal-2.9.3` is failing with the following. This is affecting both downstream packages `qgis` and `grass`. I have not tested against `qgis-ltr`.

This the highlight I can glean from the logs `-- Could NOT find Python (missing: Python_EXECUTABLE Interpreter)`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

[336963193](https://hydra.nixos.org/build/336963193)

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8laibqhi2g0rk7crx940l268is931z9x-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Re>
-- The CXX compiler identification is GNU 15.2.0
-- The C compiler identification is GNU 15.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vdaz6sk455r8sbpi7wzaf9vlz5i9yyvx-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/vdaz6sk455r8sbpi7wzaf9vlz5i9yyvx-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Could NOT find LIBEXECINFO (missing: LIBEXECINFO_LIBRARY) 
-- Could NOT find LIBUNWIND (missing: LIBUNWIND_LIBRARY LIBUNWIND_INCLUDE_DIR) 
-- Found SQLite3: /nix/store/ys77wd39wlgzrwqz9gfw1c45bc1mmklh-sqlite-3.53.1/lib/libsqlite3.so (found version "3.53.1")
-- Found GeoTIFF: /nix/store/2wxigjw56wjbn4h8fskcrclvmx4rva6a-libgeotiff-1.7.4/lib/libgeotiff.so
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found ZLIB: /nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib/libz.so (found version "1.3.2")
-- Found LibXml2: /nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib/libxml2.so (found version "2.15.3")
-- Found CURL: /nix/store/fn0k2qlkgicm4z1s53z6132kkzi5izlr-curl-8.21.0/lib/libcurl.so (found version "8.21.0")
-- Found OpenSSL: /nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib/libcrypto.so (found suitable version "3.6.3", minimum required is "1.1")
-- Found HDF5: /nix/store/0l22y9qq3nfh1si0xnka1gi7k16vzr0v-hdf5-cpp-1.14.6/lib/libhdf5_cpp.so;/nix/store/0l22y9qq3nfh1si0xnka1gi7k16vzr0v-hdf5-cpp-1.14.6/l>
-- Found PostgreSQL: /nix/store/j5820wlxia38ma1gdnd6ckkmqiq8c3vc-libpq-18.4/lib/libpq.so (found version "18.4")
-- Found XercesC: /nix/store/1kn3zvd5ayr43fbz8qzlkam1826knrjb-xerces-c-3.3.0/lib/libxerces-c.so (found version "3.3.0")
-- Could NOT find Python (missing: Python_EXECUTABLE Interpreter) 
-- The following features have been enabled:

 * Bash completion, completion for PDAL command line
 * HDF plugin, read data in the HDF format
 * PostgreSQL PointCloud plugin, read/write PostgreSQL PointCloud objects
 * TileDB plugin, read/write data from TileDB
 * E57 plugin, read/write data to and from e57 format
 * Unit tests, PDAL unit tests
 * Backtrace, build with backtrace (Libunwind/Libexecinfo) support
 * Google Cloud Storage, build with OpenSSL and others for Google storage IO support

-- The following OPTIONAL packages have been found:

 * zstd
 * LibXml2
 * PkgConfig
 * OpenSSL (required version >= 1.1)

-- The following REQUIRED packages have been found:

 * PROJ (required version >= 9.0)
   Provides coordinate system transformation and definition support
 * GDAL
   Provides general purpose raster, vector, and reference system support
 * GeoTIFF
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260711.e7a3ca8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

@imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541085
