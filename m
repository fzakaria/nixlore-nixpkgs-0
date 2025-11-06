From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rubyPackages_3_5.nokogiri
Date: Thu, 06 Nov 2025 17:36:29 +0000
Message-ID: <459215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459215
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A rubyPackages_3_5.nokogiri

fails on x86_64-darwin and aarch64-darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://cache.nixos.org/log/1hv8w2ca0kyp5m0r8nn26lxa6iny6ymz-ruby3.5-nokogiri-1.18.10.drv

### Relevant log output

```console
Building Nokogiri with a packaged version of libgumbo-1.0.0-nokogiri.
Configuration options: --enable-shared --disable-static
Copying gumbo-parser files into tmp/arm64-apple-darwin24/ports/libgumbo/1.0.0-nokogiri/gumbo-parser...
Running 'compile' for libgumbo 1.0.0-nokogiri... OK
Activating libgumbo 1.0.0-nokogiri (from ports/arm64-darwin24/libgumbo/1.0.0-nokogiri)...
checking for whether -I/nix/store/5p27zalbc1hni3gxgjdlpw6pml1j0gdb-ruby3.5-nokogiri-1.18.10/lib/ruby/gems/3.5.0/gems/nokogiri-1.18.10/ext/nokogiri/ports/arm64-darwin24/libgumbo/1.0.0-nokogiri/include is accepted as CPPFLAGS... no
checking for gumbo_parse_with_options() in nokogiri_gumbo.h... yes
checking for xmlCtxtSetOptions()... yes
checking for xmlCtxtGetOptions()... yes
checking for xmlSwitchEncodingName()... yes
checking for rb_category_warning()... yes
checking for whether -DNOKOGIRI_OTHER_LIBRARY_VERSIONS="\"libgumbo:1.0.0-nokogiri\"" is accepted as CPPFLAGS... no
creating Makefile

current directory: /nix/store/5p27zalbc1hni3gxgjdlpw6pml1j0gdb-ruby3.5-nokogiri-1.18.10/lib/ruby/gems/3.5.0/gems/nokogiri-1.18.10/ext/nokogiri
make DESTDIR\= sitearchdir\=./.gem.20251020-28629-2xw7q4 sitelibdir\=./.gem.20251020-28629-2xw7q4 clean

current directory: /nix/store/5p27zalbc1hni3gxgjdlpw6pml1j0gdb-ruby3.5-nokogiri-1.18.10/lib/ruby/gems/3.5.0/gems/nokogiri-1.18.10/ext/nokogiri
make DESTDIR\= sitearchdir\=./.gem.20251020-28629-2xw7q4 sitelibdir\=./.gem.20251020-28629-2xw7q4
compiling gumbo.c
In file included from gumbo.c:30:
In file included from ./nokogiri.h:81:
In file included from /nix/store/b246ab3wpfg53nqlgphf7700mdizw60j-ruby-3.5.0-preview1/include/ruby-3.5.0+0/ruby.h:38:
In file included from /nix/store/b246ab3wpfg53nqlgphf7700mdizw60j-ruby-3.5.0-preview1/include/ruby-3.5.0+0/ruby/ruby.h:28:
In file included from /nix/store/b246ab3wpfg53nqlgphf7700mdizw60j-ruby-3.5.0-preview1/include/ruby-3.5.0+0/ruby/internal/arithmetic.h:24:
In file included from /nix/store/b246ab3wpfg53nqlgphf7700mdizw60j-ruby-3.5.0-preview1/include/ruby-3.5.0+0/ruby/internal/arithmetic/char.h:29:
/nix/store/b246ab3wpfg53nqlgphf7700mdizw60j-ruby-3.5.0-preview1/include/ruby-3.5.0+0/ruby/internal/core/rstring.h:398:24: warning: default initialization of an object of type 'struct RString' with const member leaves the object uninitialized [-Wdefault-const-init-field-unsafe]
  398 |         struct RString retval;
      |                        ^
/nix/store/b246ab3wpfg53nqlgphf7700mdizw60j-ruby-3.5.0-preview1/include/ruby-3.5.0+0/ruby/internal/core/rbasic.h:86:17: note: member 'klass' declared 'const' here
   86 |     const VALUE klass;
      |                 ^
gumbo.c:32:10: fatal error: 'nokogiri_gumbo.h' file not found
   32 | #include "nokogiri_gumbo.h"
      |          ^~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
make: *** [Makefile:251: gumbo.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/5p27zalbc1hni3gxgjdlpw6pml1j0gdb-ruby3.5-nokogiri-1.18.10/lib/ruby/gems/3.5.0/gems/nokogiri-1.18.10 for inspection.
Results logged to /nix/store/5p27zalbc1hni3gxgjdlpw6pml1j0gdb-ruby3.5-nokogiri-1.18.10/lib/ruby/gems/3.5.0/extensions/arm64-darwin-24/3.5.0+0/nokogiri-1.18.10/gem_make.out
```

### Additional context

nix-build -A rubyPackages_3_5.nokogiri

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.32.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/dpyfd9m5acas0vl3sl2bbvq626lik1n3-nixpkgs/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/459215
