From: "Kentaro1043" <Kentaro1043@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin Build failure: uhd
Date: Fri, 02 Jan 2026 14:44:49 +0000
Message-ID: <476248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476248
X-GitHub-Login: Kentaro1043
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

- Execute `nix build github:nixos/nixpkgs/nixos-25.11#uhd`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318218838

### Relevant log output
```console
In file included from /nix/var/nix/builds/nix-33357-4050883196/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:9:
In file included from /nix/var/nix/builds/nix-33357-4050883196/source/host/include/uhd/types/dict.hpp:156:
In file included from /nix/var/nix/builds/nix-33357-4050883196/source/host/include/uhd/types/dict.ipp:13:
In file included from /nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast.hpp:33:
In file included from /nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:31:
In file included from /nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/detail/converter_numeric.hpp:31:
In file included from /nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/make_unsigned.hpp:14:
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_signed.hpp:37:25: error: in-class initializer for static data mem
ber is not a constant expression
   37 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
      |                         ^           ~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_signed.hpp:45:60: note: in instantiation of template class 'boost
::detail::is_signed_values<uhd::stream_cmd_t::stream_mode_t>' requested here
   45 |    BOOST_STATIC_CONSTANT(bool, value = (!(::boost::detail::is_signed_values<T>::minus_one  > boost::detail::is_signed_values<T>::zero)));
      |                                                            ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
  410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
      |                                                                        ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_signed.hpp:74:40: note: in instantiation of template class 'boost::detail::is_signed_helper<uhd::stream_cmd_t::stream_mode_t>' requested here
   74 |    BOOST_STATIC_CONSTANT(bool, value = type::value);
      |                                        ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
  410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
      |                                                                        ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_signed.hpp:79:85: note: in instantiation of template class 'boost::detail::is_signed_impl<uhd::stream_cmd_t::stream_mode_t>' requested here
   79 | template <class T> struct is_signed : public integral_constant<bool, boost::detail::is_signed_impl<T>::value> {};
      |                                                                                     ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/detail/converter_lexical_streams.hpp:315:44: note: in instantiation of template class 'boost::is_signed<uhd::stream_cmd_t::stream_mode_t>' requested here
  315 |         typename boost::enable_if_c<boost::is_signed<Type>::value && !boost::is_enum<Type>::value, bool>::type
      |                                            ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:449:67: note: while substituting deduced template arguments into function template 'stream_in' [with Type = uhd::stream_cmd_t::stream_mode_t]
  449 |                 -> decltype(std::declval<optimized_src_stream&>().stream_in(std::declval<lcast::exact<T>>()), optimized_src_stream{});
      |                                                                   ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:454:46: note: (skipping 1 context in backtrace; use -ftemplate-backtrace-limit=0 to see all)
  454 |             using from_src_stream = decltype(detect_type<Source>(1));
      |                                              ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:67:20: note: in instantiation of template class 'boost::detail::lexical_converter_impl<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
   67 |             return caster_type::try_convert(arg, result);
      |                    ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization 'boost::conversion::detail::try_lexical_convert<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
   42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
      |                                         ^
/nix/var/nix/builds/nix-33357-4050883196/source/host/include/uhd/types/dict.ipp:24:39: note: in instantiation of function template specialization 'boost::lexical_cast<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
   24 |                              % boost::lexical_cast<std::string>(key) % typeid(Key).name()
      |                                       ^
/nix/var/nix/builds/nix-33357-4050883196/source/host/include/uhd/types/dict.ipp:114:11: note: in instantiation of member function 'uhd::(anonymous namespace)::key_not_found<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::key_not_found' requested here
  114 |     throw key_not_found<Key, Val>(key);
      |           ^
/nix/var/nix/builds/nix-33357-4050883196/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:130:25: note: in instantiation of member function 'uhd::dict<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::operator[]' requested here
  130 |             mode_to_inst[stream_cmd.stream_mode];
      |                         ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_signed.hpp:37:38: note: integer value -1 is outside the valid range of values [0, 127] for the enumeration type 'stream_mode_t'
   37 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
      |                                      ^
In file included from /nix/var/nix/builds/nix-33357-4050883196/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:9:
In file included from /nix/var/nix/builds/nix-33357-4050883196/source/host/include/uhd/types/dict.hpp:156:
In file included from /nix/var/nix/builds/nix-33357-4050883196/source/host/include/uhd/types/dict.ipp:13:
In file included from /nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast.hpp:33:
In file included from /nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:31:
In file included from /nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/detail/converter_numeric.hpp:31:
In file included from /nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/make_unsigned.hpp:15:
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_unsigned.hpp:38:25: error: in-class initializer for static data member is not a constant expression
   38 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
      |                         ^           ~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_unsigned.hpp:45:58: note: in instantiation of template class 'boost::detail::is_unsigned_values<uhd::stream_cmd_t::stream_mode_t>' requested here
   45 |    BOOST_STATIC_CONSTANT(bool, value = (::boost::detail::is_unsigned_values<T>::minus_one > ::boost::detail::is_unsigned_values<T>::zero));
      |                                                          ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
  410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
      |                                                                        ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_unsigned.hpp:74:40: note: in instantiation of template class 'boost::detail::is_ununsigned_helper<uhd::stream_cmd_t::stream_mode_t>' requested here
   74 |    BOOST_STATIC_CONSTANT(bool, value = type::value);
      |                                        ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
  410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
      |                                                                        ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_unsigned.hpp:79:87: note: in instantiation of template class 'boost::detail::is_unsigned<uhd::stream_cmd_t::stream_mode_t>' requested here
   79 | template <class T> struct is_unsigned : public integral_constant<bool, boost::detail::is_unsigned<T>::value> {};
      |                                                                                       ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/detail/converter_lexical_streams.hpp:319:44: note: in instantiation of template class 'boost::is_unsigned<uhd::stream_cmd_t::stream_mode_t>' requested here
  319 |         typename boost::enable_if_c<boost::is_unsigned<Type>::value && !boost::is_enum<Type>::value, bool>::type
      |                                            ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:449:67: note: while substituting deduced template arguments into function template 'stream_in' [with Type = uhd::stream_cmd_t::stream_mode_t]
  449 |                 -> decltype(std::declval<optimized_src_stream&>().stream_in(std::declval<lcast::exact<T>>()), optimized_src_stream{});
      |                                                                   ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:454:46: note: (skipping 1 context in backtrace; use -ftemplate-backtrace-limit=0 to see all)
  454 |             using from_src_stream = decltype(detect_type<Source>(1));
      |                                              ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:67:20: note: in instantiation of template class 'boost::detail::lexical_converter_impl<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
   67 |             return caster_type::try_convert(arg, result);
      |                    ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization 'boost::conversion::detail::try_lexical_convert<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
   42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
      |                                         ^
/nix/var/nix/builds/nix-33357-4050883196/source/host/include/uhd/types/dict.ipp:24:39: note: in instantiation of function template specialization 'boost::lexical_cast<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
   24 |                              % boost::lexical_cast<std::string>(key) % typeid(Key).name()
      |                                       ^
/nix/var/nix/builds/nix-33357-4050883196/source/host/include/uhd/types/dict.ipp:114:11: note: in instantiation of member function 'uhd::(anonymous namespace)::key_not_found<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::key_not_found' requested here
  114 |     throw key_not_found<Key, Val>(key);
      |           ^
/nix/var/nix/builds/nix-33357-4050883196/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:130:25: note: in instantiation of member function 'uhd::dict<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::operator[]' requested here
  130 |             mode_to_inst[stream_cmd.stream_mode];
      |                         ^
/nix/store/1caqd0jlsfysp32nd38dn9hpv2609mc7-boost-1.87.0-dev/include/boost/type_traits/is_unsigned.hpp:38:38: note: integer value -1 is outside the valid range of values [0, 127] for the enumeration type 'stream_mode_t'
   38 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
      |                                      ^
2 errors generated.
make[2]: *** [lib/CMakeFiles/uhd.dir/build.make:1623: lib/CMakeFiles/uhd.dir/usrp/cores/rx_dsp_core_200.cpp.o] エラー 1
make[2]: *** 未完了のジョブを待っています....
make[1]: *** [CMakeFiles/Makefile2:1380: lib/CMakeFiles/uhd.dir/all] エラー 2
make: *** [Makefile:166: all] エラー 2
```
### Additional context

I encountered this issue while attempting to install `gnuradio`. Since `gnuradio` depends on `uhd`, the entire installation fails on `aarch64-darwin` due to this build error.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.13.0) 2.32.3`
 - nixpkgs: `/nix/store/ri19g370fjy8qwsfvg0fh7p6ziqmda4l-source`

### Notify maintainers

- @bjornfor
- @fpletz
- @tomberek
- @doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476248
