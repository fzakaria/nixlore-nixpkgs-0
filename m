From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xml-security-c
Date: Wed, 30 Sep 2026 19:14:24 +0000
Message-ID: <568763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568763
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -A xml-security-c`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347297405

### Relevant log output
```console
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in xsec
make[2]: Entering directory '/build/source/xsec'
g++ -DHAVE_CONFIG_H   -I.. -I.. -DXSEC_BUILDING_TOOLS  -Wall -W -I/nix/store/rvjz30h71nm480b0w2bvvvql2sc8v4j7-xerces-c-3.3.0/include -I/nix/store/hc6mxys4iyawmwiyaixkcl9izjrqmr2q-openssl-3.5.8-dev/include -g -O2 -c -o tools/xtest/xsec_xtest-xtest.o `test -f 'tools/xtest/xtest.cpp' || echo './'`tools/xtest/xtest.cpp
In file included from ../xsec/utils/XSECNameSpaceExpander.hpp:36,
                 from ../xsec/transformers/TXFMBase.hpp:35,
                 from ../xsec/transformers/TXFMOutputFile.hpp:33,
                 from tools/xtest/xtest.cpp:53:
../xsec/utils/XSECSafeBufferFormatter.hpp: In member function 'virtual void sbFormatTarget::writeChars(const XMLByte*, XMLSize_t, xercesc_3_3::XMLFormatter*)':
../xsec/utils/XSECSafeBufferFormatter.hpp:63:73: warning: unused parameter 'formatter' [-Wunused-parameter]
   63 |                     XERCES_CPP_NAMESPACE_QUALIFIER XMLFormatter * const formatter)
      |                                                                         ^
tools/xtest/xtest.cpp: In function 'int main(int, char**)':
tools/xtest/xtest.cpp:2470:38: error: use of deleted function 'std::basic_ostream<char, _Traits>& std::operator<<(basic_ostream<char, _Traits>&, const char16_t*) [with _Traits = char_traits<char>]'
 2470 |                      << e.getMessage() << endl;
      |                                      ^
In file included from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/ostream:42,
                 from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/iostream:43,
                 from tools/xtest/xtest.cpp:37:
/nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/ostream.h:772:5: note: declared here
  772 |     operator<<(basic_ostream<char, _Traits>&, const char16_t*) = delete;
      |     ^~~~~~~~
tools/xtest/xtest.cpp:2470:38: note: use '-fdiagnostics-all-candidates' to display considered candidates
 2470 |                      << e.getMessage() << endl;
      |                                      ^
make[2]: *** [Makefile:2621: tools/xtest/xsec_xtest-xtest.o] Error 1
make[2]: Leaving directory '/build/source/xsec'
make[1]: *** [Makefile:525: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:426: all] Error 2
```
### Additional context

Seems to be related to the latest staging cycle that upgraded gcc from 15 to 16.

### System metadata

(not relevant since I am building this package from the master branch)

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.05 (Yarara), 26.05.20260927.cf5e765`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/3a5jzlyfgc4imvkf2qibs5yb35nf0lz1-source`

### Notify maintainers

@drawbu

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568763
