From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gr-dect2: init at 0-unstable-2025-03-16
Date: Sat, 14 Mar 2026 17:49:33 +0000
Message-ID: <499864.c4060974607@nixpkgs.nixlore.dev>
In-Reply-To: <499864@nixpkgs.nixlore.dev>
References: <499864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499864#issuecomment-4060974607
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macos build is broken, so I set platform to linux:

uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:37:25: error: in-class initializer for static data member is not a constant expression
uhd>    37 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
uhd>       |                         ^           ~~~~~~~~~~~~~~~~~~~~~~~~~~
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:45:60: note: in instantiation of template class 'boost::detail::is_signed_values<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    45 |    BOOST_STATIC_CONSTANT(bool, value = (!(::boost::detail::is_signed_values<T>::minus_one  > boost::detail::is_signed_values<T>::zero)));
uhd>       |                                                            ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
uhd>   410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
uhd>       |                                                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:74:40: note: in instantiation of template class 'boost::detail::is_signed_helper<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    74 |    BOOST_STATIC_CONSTANT(bool, value = type::value);
uhd>       |                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
uhd>   410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
uhd>       |                                                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:79:85: note: in instantiation of template class 'boost::detail::is_signed_impl<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    79 | template <class T> struct is_signed : public integral_constant<bool, boost::detail::is_signed_impl<T>::value> {};
uhd>       |                                                                                     ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical_streams.hpp:315:44: note: in instantiation of template class 'boost::is_signed<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>   315 |         typename boost::enable_if_c<boost::is_signed<Type>::value && !boost::is_enum<Type>::value, bool>::type
uhd>       |                                            ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:449:67: note: while substituting deduced template arguments into function template 'stream_in' [with Type = uhd::stream_cmd_t::stream_mode_t]
uhd>   449 |                 -> decltype(std::declval<optimized_src_stream&>().stream_in(std::declval<lcast::exact<T>>()), optimized_src_stream{});
uhd>       |                                                                   ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:454:46: note: (skipping 1 context in backtrace; use -ftemplate-backtrace-limit=0 to see all)
uhd>   454 |             using from_src_stream = decltype(detect_type<Source>(1));
uhd>       |                                              ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:67:20: note: in instantiation of template class 'boost::detail::lexical_converter_impl<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    67 |             return caster_type::try_convert(arg, result);
uhd>       |                    ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization 'boost::conversion::detail::try_lexical_convert<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
uhd>       |                                         ^
uhd> /nix/build/nix-60544-4277988609/source/host/include/uhd/types/dict.ipp:24:39: note: in instantiation of function template specialization 'boost::lexical_cast<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    24 |                              % boost::lexical_cast<std::string>(key) % typeid(Key).name()
uhd>       |                                       ^
uhd> /nix/build/nix-60544-4277988609/source/host/include/uhd/types/dict.ipp:114:11: note: in instantiation of member function 'uhd::(anonymous namespace)::key_not_found<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::key_not_found' requested here
uhd>   114 |     throw key_not_found<Key, Val>(key);
uhd>       |           ^
uhd> /nix/build/nix-60544-4277988609/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:130:25: note: in instantiation of member function 'uhd::dict<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::operator[]' requested here
uhd>   130 |             mode_to_inst[stream_cmd.stream_mode];
uhd>       |                         ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:37:38: note: integer value -1 is outside the valid range of values [0, 127] for the enumeration type 'stream_mode_t'
uhd>    37 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
uhd>       |                                      ^
uhd> In file included from /nix/build/nix-60544-4277988609/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:9:
uhd> In file included from /nix/build/nix-60544-4277988609/source/host/include/uhd/types/dict.hpp:156:
uhd> In file included from /nix/build/nix-60544-4277988609/source/host/include/uhd/types/dict.ipp:13:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast.hpp:33:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:31:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_numeric.hpp:31:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/make_unsigned.hpp:15:
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:38:25: error: in-class initializer for static data member is not a constant expression
uhd>    38 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
uhd>       |                         ^           ~~~~~~~~~~~~~~~~~~~~~~~~~~
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:45:58: note: in instantiation of template class 'boost::detail::is_unsigned_values<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    45 |    BOOST_STATIC_CONSTANT(bool, value = (::boost::detail::is_unsigned_values<T>::minus_one > ::boost::detail::is_unsigned_values<T>::zero));
uhd>       |                                                          ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
uhd>   410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
uhd>       |                                                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:74:40: note: in instantiation of template class 'boost::detail::is_ununsigned_helper<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    74 |    BOOST_STATIC_CONSTANT(bool, value = type::value);
uhd>       |                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
uhd>   410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
uhd>       |                                                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:79:87: note: in instantiation of template class 'boost::detail::is_unsigned<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    79 | template <class T> struct is_unsigned : public integral_constant<bool, boost::detail::is_unsigned<T>::value> {};
uhd>       |                                                                                       ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical_streams.hpp:319:44: note: in instantiation of template class 'boost::is_unsigned<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>   319 |         typename boost::enable_if_c<boost::is_unsigned<Type>::value && !boost::is_enum<Type>::value, bool>::type
uhd>       |                                            ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:449:67: note: while substituting deduced template arguments into function template 'stream_in' [with Type = uhd::stream_cmd_t::stream_mode_t]
uhd>   449 |                 -> decltype(std::declval<optimized_src_stream&>().stream_in(std::declval<lcast::exact<T>>()), optimized_src_stream{});
uhd>       |                                                                   ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:454:46: note: (skipping 1 context in backtrace; use -ftemplate-backtrace-limit=0 to see all)
uhd>   454 |             using from_src_stream = decltype(detect_type<Source>(1));
uhd>       |                                              ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:67:20: note: in instantiation of template class 'boost::detail::lexical_converter_impl<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    67 |             return caster_type::try_convert(arg, result);
uhd>       |                    ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization 'boost::conversion::detail::try_lexical_convert<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
uhd>       |                                         ^
uhd> /nix/build/nix-60544-4277988609/source/host/include/uhd/types/dict.ipp:24:39: note: in instantiation of function template specialization 'boost::lexical_cast<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    24 |                              % boost::lexical_cast<std::string>(key) % typeid(Key).name()
uhd>       |                                       ^
uhd> /nix/build/nix-60544-4277988609/source/host/include/uhd/types/dict.ipp:114:11: note: in instantiation of member function 'uhd::(anonymous namespace)::key_not_found<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::key_not_found' requested here
uhd>   114 |     throw key_not_found<Key, Val>(key);
uhd>       |           ^
uhd> /nix/build/nix-60544-4277988609/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:130:25: note: in instantiation of member function 'uhd::dict<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::operator[]' requested here
uhd>   130 |             mode_to_inst[stream_cmd.stream_mode];
uhd>       |                         ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:38:38: note: integer value -1 is outside the valid range of values [0, 127] for the enumeration type 'stream_mode_t'
uhd>    38 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
uhd>       |                                      ^
uhd> 2 errors generated.
uhd> make[2]: *** [lib/CMakeFiles/uhd.dir/build.make:1749: lib/CMakeFiles/uhd.dir/usrp/cores/rx_dsp_core_200.cpp.o] Error 1
uhd> make[2]: *** Waiting for unfinished jobs....
uhd> [ 29%] Building CXX object lib/CMakeFiles/uhd.dir/usrp/cores/rx_dsp_core_200.cpp.o
uhd> [ 29%] Building CXX object lib/CMakeFiles/uhd.dir/usrp/cores/time64_core_200.cpp.o
uhd> make[1]: *** [CMakeFiles/Makefile2:1131: lib/CMakeFiles/uhd.dir/all] Error 2
uhd> make: *** [Makefile:166: all] Error 2
error: Cannot build '/nix/store/6w2nw3kr0a3fnv9fdpaq06rb6p12f6dc-uhd-4.9.0.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/3wvix5mbnh569m4bjfl8vqjfkv5icz2h-uhd-4.9.0.1
         /nix/store/chpwpqd5mr8h7dss55d4ka0d9sf6b5xl-uhd-4.9.0.1-dev
       Last 25 log lines:
       >   454 |             using from_src_stream = decltype(detect_type<Source>(1));
       >       |                                              ^
       > /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:67:20: note: in instantiation of template class 'boost::detail::lexical_converter_impl<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
       >    67 |             return caster_type::try_convert(arg, result);
       >       |                    ^
       > /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization 'boost::conversion::detail::try_lexical_convert<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
       >    42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
       >       |                                         ^
       > /nix/build/nix-60544-4277988609/source/host/include/uhd/types/dict.ipp:24:39: note: in instantiation of function template specialization 'boost::lexical_cast<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
       >    24 |                              % boost::lexical_cast<std::string>(key) % typeid(Key).name()
       >       |                                       ^
       > /nix/build/nix-60544-4277988609/source/host/include/uhd/types/dict.ipp:114:11: note: in instantiation of member function 'uhd::(anonymous namespace)::key_not_found<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::key_not_found' requested here
       >   114 |     throw key_not_found<Key, Val>(key);
       >       |           ^
       > /nix/build/nix-60544-4277988609/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:130:25: note: in instantiation of member function 'uhd::dict<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::operator[]' requested here
       >   130 |             mode_to_inst[stream_cmd.stream_mode];
       >       |                         ^
       > /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:38:38: note: integer value -1 is outside the valid range of values [0, 127] for the enumeration type 'stream_mode_t'
       >    38 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
       >       |                                      ^
       > 2 errors generated.
       > make[2]: *** [lib/CMakeFiles/uhd.dir/build.make:1749: lib/CMakeFiles/uhd.dir/usrp/cores/rx_dsp_core_200.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:1131: lib/CMakeFiles/uhd.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix log /nix/store/6w2nw3kr0a3fnv9fdpaq06rb6p12f6dc-uhd-4.9.0.1.drv
uhd> In file included from /nix/build/nix-60544-4277988608/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:9:
uhd> In file included from /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.hpp:156:
uhd> In file included from /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.ipp:13:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast.hpp:33:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:31:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_numeric.hpp:31:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/make_unsigned.hpp:14:
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:37:25: error: in-class initializer for static data member is not a constant expression
uhd>    37 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
uhd>       |                         ^           ~~~~~~~~~~~~~~~~~~~~~~~~~~
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:45:60: note: in instantiation of template class 'boost::detail::is_signed_values<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    45 |    BOOST_STATIC_CONSTANT(bool, value = (!(::boost::detail::is_signed_values<T>::minus_one  > boost::detail::is_signed_values<T>::zero)));
uhd>       |                                                            ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
uhd>   410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
uhd>       |                                                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:74:40: note: in instantiation of template class 'boost::detail::is_signed_helper<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    74 |    BOOST_STATIC_CONSTANT(bool, value = type::value);
uhd>       |                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
uhd>   410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
uhd>       |                                                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:79:85: note: in instantiation of template class 'boost::detail::is_signed_impl<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    79 | template <class T> struct is_signed : public integral_constant<bool, boost::detail::is_signed_impl<T>::value> {};
uhd>       |                                                                                     ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical_streams.hpp:315:44: note: in instantiation of template class 'boost::is_signed<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>   315 |         typename boost::enable_if_c<boost::is_signed<Type>::value && !boost::is_enum<Type>::value, bool>::type
uhd>       |                                            ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:449:67: note: while substituting deduced template arguments into function template 'stream_in' [with Type = uhd::stream_cmd_t::stream_mode_t]
uhd>   449 |                 -> decltype(std::declval<optimized_src_stream&>().stream_in(std::declval<lcast::exact<T>>()), optimized_src_stream{});
uhd>       |                                                                   ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:454:46: note: (skipping 1 context in backtrace; use -ftemplate-backtrace-limit=0 to see all)
uhd>   454 |             using from_src_stream = decltype(detect_type<Source>(1));
uhd>       |                                              ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:67:20: note: in instantiation of template class 'boost::detail::lexical_converter_impl<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    67 |             return caster_type::try_convert(arg, result);
uhd>       |                    ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization 'boost::conversion::detail::try_lexical_convert<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
uhd>       |                                         ^
uhd> /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.ipp:24:39: note: in instantiation of function template specialization 'boost::lexical_cast<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    24 |                              % boost::lexical_cast<std::string>(key) % typeid(Key).name()
uhd>       |                                       ^
uhd> /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.ipp:114:11: note: in instantiation of member function 'uhd::(anonymous namespace)::key_not_found<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::key_not_found' requested here
uhd>   114 |     throw key_not_found<Key, Val>(key);
uhd>       |           ^
uhd> /nix/build/nix-60544-4277988608/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:130:25: note: in instantiation of member function 'uhd::dict<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::operator[]' requested here
uhd>   130 |             mode_to_inst[stream_cmd.stream_mode];
uhd>       |                         ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_signed.hpp:37:38: note: integer value -1 is outside the valid range of values [0, 127] for the enumeration type 'stream_mode_t'
uhd>    37 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
uhd>       |                                      ^
uhd> In file included from /nix/build/nix-60544-4277988608/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:9:
uhd> In file included from /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.hpp:156:
uhd> In file included from /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.ipp:13:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast.hpp:33:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:31:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_numeric.hpp:31:
uhd> In file included from /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/make_unsigned.hpp:15:
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:38:25: error: in-class initializer for static data member is not a constant expression
uhd>    38 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
uhd>       |                         ^           ~~~~~~~~~~~~~~~~~~~~~~~~~~
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:45:58: note: in instantiation of template class 'boost::detail::is_unsigned_values<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    45 |    BOOST_STATIC_CONSTANT(bool, value = (::boost::detail::is_unsigned_values<T>::minus_one > ::boost::detail::is_unsigned_values<T>::zero));
uhd>       |                                                          ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
uhd>   410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
uhd>       |                                                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:74:40: note: in instantiation of template class 'boost::detail::is_ununsigned_helper<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    74 |    BOOST_STATIC_CONSTANT(bool, value = type::value);
uhd>       |                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/config/detail/suffix.hpp:410:72: note: expanded from macro 'BOOST_STATIC_CONSTANT'
uhd>   410 | #     define BOOST_STATIC_CONSTANT(type, assignment) static const type assignment
uhd>       |                                                                        ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:79:87: note: in instantiation of template class 'boost::detail::is_unsigned<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    79 | template <class T> struct is_unsigned : public integral_constant<bool, boost::detail::is_unsigned<T>::value> {};
uhd>       |                                                                                       ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical_streams.hpp:319:44: note: in instantiation of template class 'boost::is_unsigned<uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>   319 |         typename boost::enable_if_c<boost::is_unsigned<Type>::value && !boost::is_enum<Type>::value, bool>::type
uhd>       |                                            ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:449:67: note: while substituting deduced template arguments into function template 'stream_in' [with Type = uhd::stream_cmd_t::stream_mode_t]
uhd>   449 |                 -> decltype(std::declval<optimized_src_stream&>().stream_in(std::declval<lcast::exact<T>>()), optimized_src_stream{});
uhd>       |                                                                   ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/detail/converter_lexical.hpp:454:46: note: (skipping 1 context in backtrace; use -ftemplate-backtrace-limit=0 to see all)
uhd>   454 |             using from_src_stream = decltype(detect_type<Source>(1));
uhd>       |                                              ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:67:20: note: in instantiation of template class 'boost::detail::lexical_converter_impl<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    67 |             return caster_type::try_convert(arg, result);
uhd>       |                    ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization 'boost::conversion::detail::try_lexical_convert<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
uhd>       |                                         ^
uhd> /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.ipp:24:39: note: in instantiation of function template specialization 'boost::lexical_cast<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
uhd>    24 |                              % boost::lexical_cast<std::string>(key) % typeid(Key).name()
uhd>       |                                       ^
uhd> /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.ipp:114:11: note: in instantiation of member function 'uhd::(anonymous namespace)::key_not_found<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::key_not_found' requested here
uhd>   114 |     throw key_not_found<Key, Val>(key);
uhd>       |           ^
uhd> /nix/build/nix-60544-4277988608/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:130:25: note: in instantiation of member function 'uhd::dict<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::operator[]' requested here
uhd>   130 |             mode_to_inst[stream_cmd.stream_mode];
uhd>       |                         ^
uhd> /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:38:38: note: integer value -1 is outside the valid range of values [0, 127] for the enumeration type 'stream_mode_t'
uhd>    38 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
uhd>       |                                      ^
uhd> 2 errors generated.
uhd> make[2]: *** [lib/CMakeFiles/uhd.dir/build.make:1749: lib/CMakeFiles/uhd.dir/usrp/cores/rx_dsp_core_200.cpp.o] Error 1
uhd> make[2]: *** Waiting for unfinished jobs....
uhd> make[1]: *** [CMakeFiles/Makefile2:1380: lib/CMakeFiles/uhd.dir/all] Error 2
uhd> make: *** [Makefile:166: all] Error 2
error: Cannot build '/nix/store/647n4l4z8jqxi3qbdhxd9zbdwhlbff5r-uhd-4.9.0.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/1m0gi67b3p5pq0dp29llwrcpj74a8d4l-uhd-4.9.0.1-dev
         /nix/store/da4af5j36niw5ckjw5ydr0gi2wj884c0-uhd-4.9.0.1
       Last 25 log lines:
       >   454 |             using from_src_stream = decltype(detect_type<Source>(1));
       >       |                                              ^
       > /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast/try_lexical_convert.hpp:67:20: note: in instantiation of template class 'boost::detail::lexical_converter_impl<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
       >    67 |             return caster_type::try_convert(arg, result);
       >       |                    ^
       > /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization 'boost::conversion::detail::try_lexical_convert<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
       >    42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
       >       |                                         ^
       > /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.ipp:24:39: note: in instantiation of function template specialization 'boost::lexical_cast<std::string, uhd::stream_cmd_t::stream_mode_t>' requested here
       >    24 |                              % boost::lexical_cast<std::string>(key) % typeid(Key).name()
       >       |                                       ^
       > /nix/build/nix-60544-4277988608/source/host/include/uhd/types/dict.ipp:114:11: note: in instantiation of member function 'uhd::(anonymous namespace)::key_not_found<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::key_not_found' requested here
       >   114 |     throw key_not_found<Key, Val>(key);
       >       |           ^
       > /nix/build/nix-60544-4277988608/source/host/lib/usrp/cores/rx_dsp_core_200.cpp:130:25: note: in instantiation of member function 'uhd::dict<uhd::stream_cmd_t::stream_mode_t, std::tuple<bool, bool, bool, bool>>::operator[]' requested here
       >   130 |             mode_to_inst[stream_cmd.stream_mode];
       >       |                         ^
       > /nix/store/bi6wh1pf7sfy9f0pq59ngsh5g4v4hsmw-boost-1.89.0-dev/include/boost/type_traits/is_unsigned.hpp:38:38: note: integer value -1 is outside the valid range of values [0, 127] for the enumeration type 'stream_mode_t'
       >    38 |    static const no_cv_t minus_one = (static_cast<no_cv_t>(-1));
       >       |                                      ^
       > 2 errors generated.
       > make[2]: *** [lib/CMakeFiles/uhd.dir/build.make:1749: lib/CMakeFiles/uhd.dir/usrp/cores/rx_dsp_core_200.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:1380: lib/CMakeFiles/uhd.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix log /nix/store/647n4l4z8jqxi3qbdhxd9zbdwhlbff5r-uhd-4.9.0.1.drv
error: Cannot build '/nix/store/9qnsrpbrdrgddhca3nzizxpf35w1b5pw-gnuradio-3.10.12.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1wh56657z1346jsgbz4nbkxdbh8myql1-gnuradio-3.10.12.0-man
         /nix/store/4968lp1rsfkmm8yjwxzyn67ndij8x2s5-gnuradio-3.10.12.0
error: Cannot build '/nix/store/v1xdk57rsr9kx1q2a7b1gs8ijp6fdv76-soapyuhd-0.4.1-unstable-2025-10-05.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/phdm0989j5f2ny7gpnds9wdanbzg9a32-soapyuhd-0.4.1-unstable-2025-10-05
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/3q1vgkiz6f20npbd1rj08blrgkxw2kq1-python3-3.13.12-env.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/wz7nf5j6wa5dxdsb8d8n44827ldhcxk7-python3-3.13.12-env
error: Build failed due to failed dependency
error: Cannot build '/nix/store/jrzdd4k0ic9mpsmx02f4djhilr7qylga-gnuradio-wrapped-3.10.12.0.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/7xiqpbzz6bf4nbypwb0dlb486vq5pzij-gnuradio-wrapped-3.10.12.0
         /nix/store/qj38869njhpmq4zgbhq4r792r6yr6fsr-gnuradio-wrapped-3.10.12.0-man
error: Build failed due to failed dependency
error: Cannot build '/nix/store/i0k5mllbh1qgccphahyw3ghbrcs1wra5-gr-dect2-0-unstable-2026-05-16.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rcrlvayq5c6bw607w0484j9aribdwb5b-gr-dect2-0-unstable-2026-05-16
error: Build failed due to failed dependency
error: Cannot build '/nix/store/36cz1w8d99dbw9b1vly3d1gqq2gplsjj-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w7fj3mwc2r0irhsjb8aax653l2qw0n5p-review-shell
error: Build failed due to failed dependency
```
</details>


## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499864`
Commit: [`2e2d05de489d0e453fbd5ad62a1d42ded8402bf1`](https://github.com/NixOS/nixpkgs/commit/2e2d05de489d0e453fbd5ad62a1d42ded8402bf1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e2d05de489d0e453fbd5ad62a1d42ded8402bf1..pull/499864/head))
Merge: [`29e7d10ecfa341929b280b4ae303576043275fcf`](https://github.com/NixOS/nixpkgs/commit/29e7d10ecfa341929b280b4ae303576043275fcf)

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/23091877236


---
### `x86_64-linux`
<details>
  <summary>:white_check_mark: 1 package built:</summary>
  <ul>
    <li>gr-dect2</li>
  </ul>
</details>

---
### `aarch64-linux`
<details>
  <summary>:white_check_mark: 1 package built:</summary>
  <ul>
    <li>gr-dect2</li>
  </ul>
</details>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
