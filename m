From: "airbreather" <airbreather@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccacheStdenv: regression when building C++ with clangStdenv
Date: Fri, 17 Jul 2026 12:04:01 +0000
Message-ID: <542927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542927
X-GitHub-Login: airbreather
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I try to build a custom derivation using CCache via `ccacheStdenv.override { stdenv = clangStdenv; }`, the build fails to find standard includes.

This does not happen when:
- using `ccacheStdenv` directly, OR
- using `clangStdenv` directly, OR
- using an old enough version of Nixpkgs, even 26.11-pre

### Steps to reproduce

Save the self-contained script at the bottom of this section somewhere (I've called it "build-it.nix") with this command-line, trying out various different combinations of the three environment variables:

`nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/${REF}.tar.gz -o henlo build-it.nix --arg use-clang $USE_CLANG --arg use-ccache $USE_CCACHE`
```nix
{
	pkgs ? import <nixpkgs> { },
	use-ccache ? true,
	use-clang ? true,
}:
let
	inherit (pkgs)
		writeTextFile
		linkFarm
		ccacheStdenv
		clangStdenv
		stdenv
		cmake
	;

	cmake-lists = writeTextFile {
		name = "CMakeLists.txt";
		text = ''
			cmake_minimum_required(VERSION 3.23)
			project(hello)
			add_executable(hello)
			target_sources(hello PRIVATE HelloWorld.cxx)
			install(TARGETS hello EXPORT helloTargets)
		'';
	};

	hello-world-cxx = writeTextFile {
		name = "HelloWorld.cxx";
		text = ''
			#include <cstdio>
			int main()
			{
				std::printf("Hello World\n");
			}
		'';
	};

	tree = linkFarm "hello-world-sources" [
		{ name = "CMakeLists.txt"; path = cmake-lists; }
		{ name = "HelloWorld.cxx"; path = hello-world-cxx; }
	];

	stdenv-final =
		if use-ccache then
			if use-clang then
				ccacheStdenv.override { stdenv = clangStdenv; }
			else
				ccacheStdenv
		else if use-clang then
			clangStdenv
		else
			stdenv
		;
in
stdenv-final.mkDerivation {
	pname = "hello";
	version = "0.0.1";
	src = tree;
	nativeBuildInputs = [ cmake ];
	env = {
		CCACHE_DIR = "/tmp/ccache";
	};
	preConfigure = ''
		mkdir $CCACHE_DIR
	'';
}
```
### Expected behaviour

Only one reasonable combination fails; all other combinations succeed just fine (a2e55e31d6b0c104e92922c241ec5090be99b912 came from looking at where `26.11-pre` is tagged to), "(!)" next to where each row's env variables differ from the row that fails:

|REF|USE_CLANG|USE_CCACHE|Expected|Actual|
|-|-|-|-|-|
|59682e0069f0ed0a452e2179a7f4c1f247027b9e|true|true|succeeds|`fatal error: 'cstdio' file not found`|
|(!) a2e55e31d6b0c104e92922c241ec5090be99b912|true|true|succeeds|succeeds|
|59682e0069f0ed0a452e2179a7f4c1f247027b9e|true|(!) false|succeeds|succeeds|
|59682e0069f0ed0a452e2179a7f4c1f247027b9e|(!) false|true|succeeds|succeeds|
|59682e0069f0ed0a452e2179a7f4c1f247027b9e|(!) false|(!) false|succeeds|succeeds|

### Screenshots

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/9k6zrh1x63fwd5yhqgr4i5ibqdyi0ksl-hello-0.0.1.drv
building '/nix/store/9k6zrh1x63fwd5yhqgr4i5ibqdyi0ksl-hello-0.0.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/aa385i5bra3jid4rf6nyyksbd7c2wx3q-hello-world-sources
source root is hello-world-sources
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/share/doc/hello -DCMAKE_INSTALL_INFODIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1/lib -DCMAKE_STRIP=/nix/store/ffyp9nlwbws6cas7dg38j6hbmidni82v-ccache-links-wrapper-4.13.6/bin/strip -DCMAKE_RANLIB=/nix/store/ffyp9nlwbws6cas7dg38j6hbmidni82v-ccache-links-wrapper-4.13.6/bin/ranlib -DCMAKE_AR=/nix/store/ffyp9nlwbws6cas7dg38j6hbmidni82v-ccache-links-wrapper-4.13.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ffyp9nlwbws6cas7dg38j6hbmidni82v-ccache-links-wrapper-4.13.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ffyp9nlwbws6cas7dg38j6hbmidni82v-ccache-links-wrapper-4.13.6/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done (0.5s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_FIND_USE_PACKAGE_REGISTRY
    CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/hello-world-sources/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j32 SHELL=/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash
[ 50%] Building CXX object CMakeFiles/hello.dir/HelloWorld.cxx.o
/build/hello-world-sources/HelloWorld.cxx:1:13: fatal error: 'cstdio' file not found
    1 |                         #include <cstdio>
      |                                  ^~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/hello.dir/build.make:79: CMakeFiles/hello.dir/HelloWorld.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hello.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: Cannot build '/nix/store/9k6zrh1x63fwd5yhqgr4i5ibqdyi0ksl-hello-0.0.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/lmb1hph57p70irg154j9mp56czhh265b-hello-0.0.1
       Last 25 log lines:
       >     CMAKE_FIND_USE_PACKAGE_REGISTRY
       >     CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
       >     CMAKE_INSTALL_DOCDIR
       >     CMAKE_INSTALL_INCLUDEDIR
       >     CMAKE_INSTALL_INFODIR
       >     CMAKE_INSTALL_LIBDIR
       >     CMAKE_INSTALL_LIBEXECDIR
       >     CMAKE_INSTALL_LOCALEDIR
       >     CMAKE_INSTALL_MANDIR
       >     CMAKE_INSTALL_SBINDIR
       >
       > 
       > -- Build files have been written to: /build/hello-world-sources/build
       > cmake: enabled parallel building
       > cmake: enabled parallel installing
       > Running phase: buildPhase
       > build flags: -j32 SHELL=/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash
       > [ 50%] Building CXX object CMakeFiles/hello.dir/HelloWorld.cxx.o
       > /build/hello-world-sources/HelloWorld.cxx:1:13: fatal error: 'cstdio' file not found
       >     1 |                         #include <cstdio>
       >       |                                  ^~~~~~~~
       > 1 error generated.
       > make[2]: *** [CMakeFiles/hello.dir/build.make:79: CMakeFiles/hello.dir/HelloWorld.cxx.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hello.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix-store -l /nix/store/9k6zrh1x63fwd5yhqgr4i5ibqdyi0ksl-hello-0.0.1.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2-arch3-1, EndeavourOS, noversion, 2023.08.05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wj56k9p2bzajg0b1p0s37adnm0cdwxcy-nixpkgs/nixpkgs`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542927
