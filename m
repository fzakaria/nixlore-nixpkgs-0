From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Wed, 05 Nov 2025 12:53:22 +0000
Message-ID: <458755.c3491053753@nixpkgs.nixlore.dev>
In-Reply-To: <458755@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#issuecomment-3491053753
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458755`
Commit: [`6206b0b5ca4468de9d52d5a2c8c9c840503800ca`](https://github.com/NixOS/nixpkgs/commit/6206b0b5ca4468de9d52d5a2c8c9c840503800ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6206b0b5ca4468de9d52d5a2c8c9c840503800ca..pull/458755/head))
Merge: [`fe980beced4663979815d2a98587cc42f8024b62`](https://github.com/NixOS/nixpkgs/commit/fe980beced4663979815d2a98587cc42f8024b62)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19095238203

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- cloudcompare
- colmap
- colmapWithCuda
- dartsim
- digikam
- flann
- hugin
- pcl
- python312Packages.dartsim
- python313Packages.dartsim
- rtabmap

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- cloudcompare
- colmap
- colmapWithCuda
- dartsim
- digikam
- flann
- hugin
- pcl
- python312Packages.dartsim
- python313Packages.dartsim
- rtabmap

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- dartsim
- python312Packages.dartsim
- python313Packages.dartsim

  :white_check_mark: 3 packages built:

- colmap
- flann
- pcl

---

Error logs: `x86_64-darwin`

dartsim
<pre>/nix/build/nix-52680-1016607239/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-52680-1016607239/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-52680-1016607239/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3579: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4422: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

python312Packages.dartsim
<pre>/nix/build/nix-52680-1016607241/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-52680-1016607241/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-52680-1016607241/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3702: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4545: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

python313Packages.dartsim
<pre>/nix/build/nix-52680-1016607240/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-52680-1016607240/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-52680-1016607240/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3702: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4545: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- dartsim
- python312Packages.dartsim
- python313Packages.dartsim

  :white_check_mark: 3 packages built:

- colmap
- flann
- pcl

---

Error logs: `aarch64-darwin`

dartsim
<pre>/nix/build/nix-7244-1565868012/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-7244-1565868012/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-7244-1565868012/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[ 10%] Building CXX object dart/CMakeFiles/dart.dir/integration/EulerIntegrator.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3579: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4422: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

python312Packages.dartsim
<pre>/nix/build/nix-7244-1565868014/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-7244-1565868014/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-7244-1565868014/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/EulerIntegrator.cpp.o
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3702: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4545: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

python313Packages.dartsim
<pre>/nix/build/nix-7244-1565868013/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-7244-1565868013/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-7244-1565868013/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/EulerIntegrator.cpp.o
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3702: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4545: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>
