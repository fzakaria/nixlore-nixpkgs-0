From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: avro-cpp
Date: Wed, 15 Oct 2025 00:33:19 +0000
Message-ID: <452114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452114
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/400bc8396c2d8c2891943808e36462869bfac4e1#legacyPackages.x86_64-linux.avro-cpp` (HEAD as of writing)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308804852

### Relevant log output
```console
[  8%] Building CXX object CMakeFiles/avrocpp_s.dir/impl/NodeImpl.cc.o
[  8%] Building CXX object CMakeFiles/avrocpp_s.dir/impl/Node.cc.o
In file included from /nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/format.h:4,
                 from /nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/core.h:5,
                 from /build/avro-cpp-1.12.0/include/avro/Exception.hh:23,
                 from /build/avro-cpp-1.12.0/include/avro/Node.hh:30,
                 from /build/avro-cpp-1.12.0/include/avro/GenericDatum.hh:29,
                 from /build/avro-cpp-1.12.0/include/avro/NodeImpl.hh:23,
                 from /build/avro-cpp-1.12.0/impl/NodeImpl.cc:19:
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/base.h: In instantiation of 'static void fmt::v11::detail::value<Context>::format_custom(void*, fmt::v11::parse_context<typename Context::char_type>&, Context&) [with T = avro::Name; Formatter = fmt::v11::formatter<avro::Name>; Context = fmt::v11::context; typename Context::char_type = char]':
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/base.h:2255:19:   required from constexpr fmt::v11::detail::value<Context>::value(T&, fmt::v11::detail::custom_tag) [with T = const avro::Name; typename std::enable_if<has_formatter<T, typename Context::char_type>(), int>::type <anonymous> = 0; Context = fmt::v11::context]'
 2255 |     custom.format = format_custom<value_type, formatter<value_type, char_type>>;
      |     ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/base.h:2235:65:   required from fmt::v11::detail::value<Context>::value(T&) [with T = const avro::Name; typename std::enable_if<(std::integral_constant<bool, (((((((std::is_class<T>::value || std::is_enum<T>::value) || std::is_union<T>::value) || std::is_array<_Up>::value) && (! fmt::v11::detail::has_to_string_view<T, void>::value)) && (! fmt::v11::detail::is_named_arg<T>::value)) && (! fmt::v11::detail::use_format_as<T>::value)) && (! fmt::v11::detail::use_format_as_member<typename std::remove_const<T>::type, std::integral_constant<bool, true> >::value))>::value || (!1)), int>::type <anonymous> = 0; Context = fmt::v11::context]'
 2235 |   FMT_CONSTEXPR20 FMT_INLINE value(T& x) : value(x, custom_tag()) {}
      |                                                                 ^
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/format.h:4201:17:   required from 'std::string fmt::v11::format(format_string<T ...>, T&& ...) [with T = {const avro::Name&}; std::string = std::__cxx11::basic_string<char>; format_string<T ...> = fstring<const avro::Name&>]'
 4201 |   return vformat(fmt.str, vargs<T...>{{args...}});
      |          ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/avro-cpp-1.12.0/include/avro/Exception.hh:37:41:   required from 'avro::Exception::Exception(fmt::v11::format_string<T ...>, Args&& ...) [with Args = {const avro::Name&}; fmt::v11::format_string<T ...> = fmt::v11::fstring<const avro::Name&>]'
   37 |         : std::runtime_error(fmt::format(fmt, std::forward<Args>(args)...)) {}
      |                              ~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/avro-cpp-1.12.0/include/avro/NodeImpl.hh:283:65:   required from here
  283 |             throw Exception("Could not follow symbol {}", name());
      |                                                                 ^
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/base.h:2275:29: error: passing 'const fmt::v11::formatter<avro::Name>' as 'this' argument discards qualifiers [-fpermissive]
 2275 |     ctx.advance_to(cf.format(*static_cast<qualified_type*>(arg), ctx));
      |                    ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/avro-cpp-1.12.0/include/avro/Node.hh:222:10: note:   in call to 'auto fmt::v11::formatter<avro::Name>::format(const avro::Name&, FormatContext&) [with FormatContext = fmt::v11::context]'
  222 |     auto format(const avro::Name &n, FormatContext &ctx) {
      |          ^~~~~~
In file included from /nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/format.h:4,
                 from /nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/core.h:5,
                 from /build/avro-cpp-1.12.0/include/avro/Exception.hh:23,
                 from /build/avro-cpp-1.12.0/include/avro/Node.hh:30,
                 from /build/avro-cpp-1.12.0/include/avro/GenericDatum.hh:29,
                 from /build/avro-cpp-1.12.0/include/avro/NodeImpl.hh:23,
                 from /build/avro-cpp-1.12.0/impl/NodeImpl.cc:19:
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/base.h: In instantiation of 'static void fmt::v11::detail::value<Context>::format_custom(void*, fmt::v11::parse_context<typename Context::char_type>&, Context&) [with T = avro::Name; Formatter = fmt::v11::formatter<avro::Name>; Context = fmt::v11::context; typename Context::char_type = char]':
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/base.h:2255:19:   required from constexpr fmt::v11::detail::value<Context>::value(T&, fmt::v11::detail::custom_tag) [with T = const avro::Name; typename std::enable_if<has_formatter<T, typename Context::char_type>(), int>::type <anonymous> = 0; Context = fmt::v11::context]'
 2255 |     custom.format = format_custom<value_type, formatter<value_type, char_type>>;
      |     ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/base.h:2235:65:   required from fmt::v11::detail::value<Context>::value(T&) [with T = const avro::Name; typename std::enable_if<(std::integral_constant<bool, (((((((std::is_class<T>::value || std::is_enum<T>::value) || std::is_union<T>::value) || std::is_array<_Up>::value) && (! fmt::v11::detail::has_to_string_view<T, void>::value)) && (! fmt::v11::detail::is_named_arg<T>::value)) && (! fmt::v11::detail::use_format_as<T>::value)) && (! fmt::v11::detail::use_format_as_member<typename std::remove_const<T>::type, std::integral_constant<bool, true> >::value))>::value || (!1)), int>::type <anonymous> = 0; Context = fmt::v11::context]'
 2235 |   FMT_CONSTEXPR20 FMT_INLINE value(T& x) : value(x, custom_tag()) {}
      |                                                                 ^
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/format.h:4201:17:   required from 'std::string fmt::v11::format(format_string<T ...>, T&& ...) [with T = {const avro::Name&}; std::string = std::__cxx11::basic_string<char>; format_string<T ...> = fstring<const avro::Name&>]'
 4201 |   return vformat(fmt.str, vargs<T...>{{args...}});
      |          ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/avro-cpp-1.12.0/include/avro/Exception.hh:37:41:   required from 'avro::Exception::Exception(fmt::v11::format_string<T ...>, Args&& ...) [with Args = {const avro::Name&}; fmt::v11::format_string<T ...> = fmt::v11::fstring<const avro::Name&>]'
   37 |         : std::runtime_error(fmt::format(fmt, std::forward<Args>(args)...)) {}
      |                              ~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/avro-cpp-1.12.0/include/avro/NodeImpl.hh:283:65:   required from here
  283 |             throw Exception("Could not follow symbol {}", name());
      |                                                                 ^
/nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/base.h:2275:29: error: passing 'const fmt::v11::formatter<avro::Name>' as 'this' argument discards qualifiers [-fpermissive]
 2275 |     ctx.advance_to(cf.format(*static_cast<qualified_type*>(arg), ctx));
      |                    ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/avro-cpp-1.12.0/include/avro/Node.hh:222:10: note:   in call to 'auto fmt::v11::formatter<avro::Name>::format(const avro::Name&, FormatContext&) [with FormatContext = fmt::v11::context]'
  222 |     auto format(const avro::Name &n, FormatContext &ctx) {
      |          ^~~~~~
make[2]: *** [CMakeFiles/avrocpp.dir/build.make:121: CMakeFiles/avrocpp.dir/impl/NodeImpl.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  9%] Building CXX object CMakeFiles/avrocpp_s.dir/impl/ResolverSchema.cc.o
make[2]: *** [CMakeFiles/avrocpp_s.dir/build.make:121: CMakeFiles/avrocpp_s.dir/impl/NodeImpl.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/format.h:4,
                 from /nix/store/ajzaakbyyn9l9dzgp01g7bvfijqvpb6j-fmt-11.2.0-dev/include/fmt/core.h:5,
                 from /build/avro-cpp-1.12.0/include/avro/Exception.hh:23,
                 from /build/avro-cpp-1.12.0/include/avro/NodeConcepts.hh:24,
                 from /build/avro-cpp-1.12.0/impl/Compiler.cc:25:
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), j_edb242d_20250930041725`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/i78cryn92gv4pjkq1nanc8h3frz48y1m-source`

### Notify maintainers

@rasendubi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [ ] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452114
