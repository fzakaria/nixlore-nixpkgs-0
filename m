From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: dbus.debug
Date: Mon, 03 Nov 2025 10:11:42 +0000
Message-ID: <458054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458054
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

2fb006b87f04

### Introduction

Building **dbus.debug** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A dbus.debug && nix-build '<nixpkgs>' -A dbus.debug --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#dbus.debug && nix build nixpkgs#dbus.debug --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A dbus.debug)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#dbus.debug)
```
### Diffoscope log
```console
--- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug
+++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check
│   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src
├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src
│ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay
│ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay
│ │ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay/dbus-1.14.10
│ │ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay/dbus-1.14.10
│ │ │ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay/dbus-1.14.10/Makefile.in
│ │ │ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay/dbus-1.14.10/Makefile.in
│ │ │ │ @@ -11,15 +11,15 @@
│ │ │ │  # but WITHOUT ANY WARRANTY, to the extent permitted by law; without
│ │ │ │  # even the implied warranty of MERCHANTABILITY or FITNESS FOR A
│ │ │ │  # PARTICULAR PURPOSE.
│ │ │ │  
│ │ │ │  @SET_MAKE@
│ │ │ │  
│ │ │ │  # aminclude_static.am generated automatically by Autoconf
│ │ │ │ +# from AX_AM_MACROS_STATIC on Mon Nov  3 10:05:50 UTC 2025
│ │ │ │ -# from AX_AM_MACROS_STATIC on Thu Oct  9 07:32:46 UTC 2025
│ │ │ │  
│ │ │ │  VPATH = @srcdir@
│ │ │ │  am__is_gnu_make = { \
│ │ │ │    if test -z '$(MAKELEVEL)'; then \
│ │ │ │      false; \
│ │ │ │    elif test -n '$(MAKE_HOST)'; then \
│ │ │ │      true; \
│ │ │ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay/dbus-1.14.10/aminclude_static.am
│ │ │ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay/dbus-1.14.10/aminclude_static.am
│ │ │ │ @@ -1,10 +1,10 @@
│ │ │ │  
│ │ │ │  # aminclude_static.am generated automatically by Autoconf
│ │ │ │ +# from AX_AM_MACROS_STATIC on Mon Nov  3 10:05:50 UTC 2025
│ │ │ │ -# from AX_AM_MACROS_STATIC on Thu Oct  9 07:32:46 UTC 2025
│ │ │ │  
│ │ │ │  
│ │ │ │  # Code coverage
│ │ │ │  #
│ │ │ │  # Optional:
│ │ │ │  #  - CODE_COVERAGE_DIRECTORY: Top-level directory for code coverage reporting.
│ │ │ │  #    Multiple directories may be specified, separated by whitespace.
│ │ │ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay/dbus-1.14.10/bus
│ │ │ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay/dbus-1.14.10/bus
│ │ │ │ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay/dbus-1.14.10/bus/Makefile.in
│ │ │ │ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay/dbus-1.14.10/bus/Makefile.in
│ │ │ │ │ @@ -11,15 +11,15 @@
│ │ │ │ │  # but WITHOUT ANY WARRANTY, to the extent permitted by law; without
│ │ │ │ │  # even the implied warranty of MERCHANTABILITY or FITNESS FOR A
│ │ │ │ │  # PARTICULAR PURPOSE.
│ │ │ │ │  
│ │ │ │ │  @SET_MAKE@
│ │ │ │ │  
│ │ │ │ │  # aminclude_static.am generated automatically by Autoconf
│ │ │ │ │ -# from AX_AM_MACROS_STATIC on Thu Oct  9 07:32:46 UTC 2025
│ │ │ │ │ +# from AX_AM_MACROS_STATIC on Mon Nov  3 10:05:50 UTC 2025
│ │ │ │ │  
│ │ │ │ │  
│ │ │ │ │  
│ │ │ │ │  VPATH = @srcdir@
│ │ │ │ │  am__is_gnu_make = { \
│ │ │ │ │    if test -z '$(MAKELEVEL)'; then \
│ │ │ │ │      false; \
│ │ │ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay/dbus-1.14.10/dbus
│ │ │ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay/dbus-1.14.10/dbus
│ │ │ │ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay/dbus-1.14.10/dbus/Makefile.in
│ │ │ │ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay/dbus-1.14.10/dbus/Makefile.in
│ │ │ │ │ @@ -11,15 +11,15 @@
│ │ │ │ │  # but WITHOUT ANY WARRANTY, to the extent permitted by law; without
│ │ │ │ │  # even the implied warranty of MERCHANTABILITY or FITNESS FOR A
│ │ │ │ │  # PARTICULAR PURPOSE.
│ │ │ │ │  
│ │ │ │ │  @SET_MAKE@
│ │ │ │ │  
│ │ │ │ │  # aminclude_static.am generated automatically by Autoconf
│ │ │ │ │ -# from AX_AM_MACROS_STATIC on Thu Oct  9 07:32:46 UTC 2025
│ │ │ │ │ +# from AX_AM_MACROS_STATIC on Mon Nov  3 10:05:50 UTC 2025
│ │ │ │ │  
│ │ │ │ │  
│ │ │ │ │  
│ │ │ │ │  VPATH = @srcdir@
│ │ │ │ │  am__is_gnu_make = { \
│ │ │ │ │    if test -z '$(MAKELEVEL)'; then \
│ │ │ │ │      false; \
│ │ │ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay/dbus-1.14.10/test
│ │ │ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay/dbus-1.14.10/test
│ │ │ │ │   --- /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug/src/overlay/dbus-1.14.10/test/Makefile.in
│ │ │ │ ├── +++ /nix/store/2r0p6kwb1cx6n4wdjzdp11dz22pvwka5-dbus-1.14.10-debug.check/src/overlay/dbus-1.14.10/test/Makefile.in
│ │ │ │ │ @@ -11,15 +11,15 @@
│ │ │ │ │  # but WITHOUT ANY WARRANTY, to the extent permitted by law; without
│ │ │ │ │  # even the implied warranty of MERCHANTABILITY or FITNESS FOR A
│ │ │ │ │  # PARTICULAR PURPOSE.
│ │ │ │ │  
│ │ │ │ │  @SET_MAKE@
│ │ │ │ │  
│ │ │ │ │  # aminclude_static.am generated automatically by Autoconf
│ │ │ │ │ -# from AX_AM_MACROS_STATIC on Thu Oct  9 07:32:46 UTC 2025
│ │ │ │ │ +# from AX_AM_MACROS_STATIC on Mon Nov  3 10:05:50 UTC 2025
│ │ │ │ │  
│ │ │ │ │  
│ │ │ │ │  
│ │ │ │ │  
│ │ │ │ │  VPATH = @srcdir@
│ │ │ │ │  am__is_gnu_make = { \
│ │ │ │ │    if test -z '$(MAKELEVEL)'; then \
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458054
