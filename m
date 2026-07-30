From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: 4.9.0.1 -> 4.10.0.0
Date: Thu, 30 Jul 2026 14:05:30 +0000
Message-ID: <547121.c5131847275@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121#issuecomment-5131847275
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant part of `srsran` build failures:
```
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:70:15: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'? [-Wtemplate-body]
   70 |         (std::is_same_v<data_t,
      |               ^~~~~~~~~
      |               is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:70:31: error: expected primary-expression before ',' token [-Wtemplate-body]
   70 |         (std::is_same_v<data_t,
      |                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:71:20: error: expected primary-expression before '>' token [-Wtemplate-body]
   71 |              size_t> || std::is_same_v<data_t, unsigned long> || std::is_same_v<data_t, unsigned long long>)&&!std::
      |                    ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:71:22: error: expected primary-expression before '||' token [-Wtemplate-body]
   71 |              size_t> || std::is_same_v<data_t, unsigned long> || std::is_same_v<data_t, unsigned long long>)&&!std::
      |                      ^~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:71:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'? [-Wtemplate-body]
   71 |              size_t> || std::is_same_v<data_t, unsigned long> || std::is_same_v<data_t, unsigned long long>)&&!std::
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:71:46: error: expected primary-expression before ',' token [-Wtemplate-body]
   71 |              size_t> || std::is_same_v<data_t, unsigned long> || std::is_same_v<data_t, unsigned long long>)&&!std::
      |                                              ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:71:48: error: expected primary-expression before 'unsigned' [-Wtemplate-body]
   71 |              size_t> || std::is_same_v<data_t, unsigned long> || std::is_same_v<data_t, unsigned long long>)&&!std::
      |                                                ^~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:71:47: error: expected ')' before 'unsigned' [-Wtemplate-body]
   71 |              size_t> || std::is_same_v<data_t, unsigned long> || std::is_same_v<data_t, unsigned long long>)&&!std::
      |                                               ^~~~~~~~~
      |                                               )
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:70:9: note: to match this '('
   70 |         (std::is_same_v<data_t,
      |         ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:93:6: error: expected ')' before 'else' [-Wtemplate-body]
   93 |     } else {
      |      ^~~~~
      |      )
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:69:18: note: to match this '('
   69 |     if constexpr (
      |                  ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:96:1: error: expected primary-expression before '}' token [-Wtemplate-body]
   96 | }
      | ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp: At global scope:
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:169:10: error: template argument 1 is invalid
  169 |         T> && !std::is_floating_point_v<T> && !std::is_same_v<T, int8_t> && !std::is_same_v<T, uint8_t> && !std::is_enum_v<T> && !detail::has_to_string_method<T>::value,
      |          ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:169:10: error: template argument 1 is invalid
  169 |         T> && !std::is_floating_point_v<T> && !std::is_same_v<T, int8_t> && !std::is_same_v<T, uint8_t> && !std::is_enum_v<T> && !detail::has_to_string_method<T>::value,
      |          ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:169:10: error: template argument 1 is invalid
  169 |         T> && !std::is_floating_point_v<T> && !std::is_same_v<T, int8_t> && !std::is_same_v<T, uint8_t> && !std::is_enum_v<T> && !detail::has_to_string_method<T>::value,
      |          ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:169:10: error: template argument 1 is invalid
  169 |         T> && !std::is_floating_point_v<T> && !std::is_same_v<T, int8_t> && !std::is_same_v<T, uint8_t> && !std::is_enum_v<T> && !detail::has_to_string_method<T>::value,
      |          ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:168:10: error: 'is_arithmetic_v' is not a member of 'std'; did you mean 'is_arithmetic'?
  168 |     std::is_arithmetic_v<
      |          ^~~~~~~~~~~~~~~
      |          is_arithmetic
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:169:10: error: template argument 1 is invalid
  169 |         T> && !std::is_floating_point_v<T> && !std::is_same_v<T, int8_t> && !std::is_same_v<T, uint8_t> && !std::is_enum_v<T> && !detail::has_to_string_method<T>::value,
      |          ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:167:30: error: invalid use of template-name 'std::enable_if_t' without an argument list
  167 | auto to_str(const T& val) -> std::enable_if_t<
      |                              ^~~
In file included from /nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/bits/move.h:37,
                 from /nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/bits/atomic_base.h:40,
                 from /nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/atomic:52,
                 from /build/source/lib/src/phy/rf/rf_uhd_imp.cc:22:
/nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/type_traits:2838:11: note: 'template<bool _Cond, class _Tp> using std::enable_if_t = typename std::enable_if::type' declared here
 2838 |     using enable_if_t = typename enable_if<_Cond, _Tp>::type;
      |           ^~~~~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:167:46: error: expected initializer before '<' token
  167 | auto to_str(const T& val) -> std::enable_if_t<
      |                                              ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:63: error: template argument 1 is invalid
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:63: error: template argument 1 is invalid
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:63: error: template argument 1 is invalid
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:63: error: template argument 1 is invalid
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:52: error: 'is_enum_v' is not a member of 'std'; did you mean 'is_enum'?
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                    ^~~~~~~~~
      |                                                    is_enum
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:63: error: template argument 1 is invalid
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:30: error: invalid use of template-name 'std::enable_if_t' without an argument list
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                              ^~~
/nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/type_traits:2838:11: note: 'template<bool _Cond, class _Tp> using std::enable_if_t = typename std::enable_if::type' declared here
 2838 |     using enable_if_t = typename enable_if<_Cond, _Tp>::type;
      |           ^~~~~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:179:46: error: expected initializer before '<' token
  179 | auto to_str(const T& val) -> std::enable_if_t<std::is_enum_v<T>, std::string>
      |                                              ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
[ 69%] Building CXX object lib/test/rlc/CMakeFiles/rlc_um_nr_pdu_test.dir/rlc_um_nr_pdu_test.cc.o
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:31: error: template argument 1 is invalid
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:31: error: template argument 1 is invalid
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:31: error: template argument 1 is invalid
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:31: error: template argument 1 is invalid
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:10: error: 'is_floating_point_v' is not a member of 'std'; did you mean 'is_floating_point'?
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |          ^~~~~~~~~~~~~~~~~~~
      |          is_floating_point
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:190:31: error: template argument 1 is invalid
  190 |     std::is_floating_point_v<T> && !detail::has_to_string_method<T>::value,
      |                               ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:189:30: error: invalid use of template-name 'std::enable_if_t' without an argument list
  189 | auto to_str(const T& val) -> std::enable_if_t<
      |                              ^~~
/nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/type_traits:2838:11: note: 'template<bool _Cond, class _Tp> using std::enable_if_t = typename std::enable_if::type' declared here
 2838 |     using enable_if_t = typename enable_if<_Cond, _Tp>::type;
      |           ^~~~~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:189:46: error: expected initializer before '<' token
  189 | auto to_str(const T& val) -> std::enable_if_t<
      |                                              ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:49: error: template argument 1 is invalid
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                                                 ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:49: error: template argument 1 is invalid
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                                                 ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:49: error: template argument 1 is invalid
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                                                 ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:49: error: template argument 1 is invalid
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                                                 ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:49: error: template argument 1 is invalid
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                                                 ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:8: error: invalid use of template-name 'std::enable_if_t' without an argument list
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |        ^~~
/nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/type_traits:2838:11: note: 'template<bool _Cond, class _Tp> using std::enable_if_t = typename std::enable_if::type' declared here
 2838 |     using enable_if_t = typename enable_if<_Cond, _Tp>::type;
      |           ^~~~~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:205:24: error: expected initializer before '<' token
  205 |     -> std::enable_if_t<std::is_same_v<T, int8_t> || std::is_same_v<T, signed char>,
      |                        ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:50: error: template argument 1 is invalid
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                                                  ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:50: error: template argument 1 is invalid
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                                                  ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:50: error: template argument 1 is invalid
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                                                  ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:50: error: template argument 1 is invalid
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                                                  ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:30: error: 'is_same_v' is not a member of 'std'; did you mean 'is_same'?
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                              ^~~~~~~~~
      |                              is_same
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:50: error: template argument 1 is invalid
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                                                  ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:8: error: invalid use of template-name 'std::enable_if_t' without an argument list
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |        ^~~
/nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/type_traits:2838:11: note: 'template<bool _Cond, class _Tp> using std::enable_if_t = typename std::enable_if::type' declared here
 2838 |     using enable_if_t = typename enable_if<_Cond, _Tp>::type;
      |           ^~~~~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:214:24: error: expected initializer before '<' token
  214 |     -> std::enable_if_t<std::is_same_v<T, uint8_t> || std::is_same_v<T, unsigned char>,
      |                        ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:85: error: template argument 1 is invalid
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                                                                                     ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:85: error: template argument 1 is invalid
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                                                                                     ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:85: error: template argument 1 is invalid
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                                                                                     ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:85: error: template argument 1 is invalid
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                                                                                     ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:30: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                              ^~~~~~~~~~~~~~~~
      |                              is_convertible
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:85: error: template argument 1 is invalid
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                                                                                     ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:8: error: invalid use of template-name 'std::enable_if_t' without an argument list
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |        ^~~
/nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/type_traits:2838:11: note: 'template<bool _Cond, class _Tp> using std::enable_if_t = typename std::enable_if::type' declared here
 2838 |     using enable_if_t = typename enable_if<_Cond, _Tp>::type;
      |           ^~~~~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/utils/cast.hpp:243:24: error: expected initializer before '<' token
  243 |     -> std::enable_if_t<std::is_convertible_v<decltype(val.to_string()), std::string>,
      |                        ^
[ 69%] Linking CXX static library libenb_cfg_parser.a
In file included from /nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/stream.hpp:11,
                 from /nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/device.hpp:12,
                 from /nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/usrp/multi_usrp.hpp:28,
                 from /build/source/lib/src/phy/rf/rf_uhd_imp.cc:29:
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/actions.hpp:104:20: error: 'optional' in namespace 'std' does not name a template type
  104 |         const std::optional<uint64_t>& tsf);
      |                    ^~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/actions.hpp:104:15: note: 'std::optional' is only available from C++17 onwards
  104 |         const std::optional<uint64_t>& tsf);
      |               ^~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/actions.hpp:104:28: error: expected ',' or '...' before '<' token
  104 |         const std::optional<uint64_t>& tsf);
      |                            ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/actions.hpp:119:20: error: 'optional' in namespace 'std' does not name a template type
  119 |         const std::optional<uint64_t>& tsf);
      |                    ^~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/actions.hpp:119:15: note: 'std::optional' is only available from C++17 onwards
  119 |         const std::optional<uint64_t>& tsf);
      |               ^~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/actions.hpp:119:28: error: expected ',' or '...' before '<' token
  119 |         const std::optional<uint64_t>& tsf);
      |                            ^
[ 69%] Built target enb_cfg_parser
[ 69%] Building CXX object lib/test/rlc/CMakeFiles/rlc_um_nr_test.dir/rlc_um_nr_test.cc.o
In file included from /nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/register_iface_holder.hpp:9,
                 from /nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/noc_block_base.hpp:14,
                 from /nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/radio_control.hpp:11,
                 from /nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/extension/extension.hpp:11,
                 from /nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/usrp/multi_usrp.hpp:29:
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/register_iface.hpp:109:64: error: 'optional' is not a member of 'std'
  109 |         uint32_t addr, const std::vector<uint32_t>& data, std::optional<uint64_t>)>;
      |                                                                ^~~~~~~~
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/register_iface.hpp:109:64: note: 'std::optional' is only available from C++17 onwards
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/register_iface.hpp:109:82: error: expression list treated as compound expression in functional cast [-fpermissive]
  109 |         uint32_t addr, const std::vector<uint32_t>& data, std::optional<uint64_t>)>;
      |                                                                                  ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/register_iface.hpp:109:83: error: template argument 1 is invalid
  109 |         uint32_t addr, const std::vector<uint32_t>& data, std::optional<uint64_t>)>;
      |                                                                                   ^
/nix/store/kkbwcqjgsjlp9267mx18if6irm0c7b60-uhd-4.10.0.0-dev/include/uhd/rfnoc/register_iface.hpp:351:45: error: 'async_msg_callback_t' has not been declared; did you mean 'async_msg_validator_t'?
  351 |     virtual void register_async_msg_handler(async_msg_callback_t callback_f) = 0;
      |                                             ^~~~~~~~~~~~~~~~~~~~
      |                                             async_msg_validator_t
/build/source/lib/src/phy/rf/rf_uhd_imp.cc:152:43: error: field 'tx_freq' has incomplete type 'std::array<double, 20>'
  152 |   std::array<double, SRSRAN_MAX_CHANNELS> tx_freq             = {};
      |                                           ^~~~~~~
In file included from /nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/tuple:40,
                 from /nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/bits/unique_ptr.h:36,
                 from /nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/bits/shared_ptr_base.h:59,
                 from /nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/bits/shared_ptr.h:53,
                 from /nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/condition_variable:47,
                 from /build/source/lib/src/phy/rf/rf_uhd_imp.cc:23:
/nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/bits/stl_pair.h:99:12: note: declaration of 'struct std::array<double, 20>'
   99 |     struct array;
      |            ^~~~~
/build/source/lib/src/phy/rf/rf_uhd_imp.cc:153:43: error: field 'rx_freq' has incomplete type 'std::array<double, 20>'
  153 |   std::array<double, SRSRAN_MAX_CHANNELS> rx_freq             = {};
      |                                           ^~~~~~~
/nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/bits/stl_pair.h:99:12: note: declaration of 'struct std::array<double, 20>'
   99 |     struct array;
      |            ^~~~~
/build/source/lib/src/phy/rf/rf_uhd_imp.cc:157:62: error: field 'tx_gain_db' has incomplete type 'std::array<std::pair<double, double>, 20>'
  157 |   std::array<std::pair<double, double>, SRSRAN_MAX_CHANNELS> tx_gain_db = {};
      |                                                              ^~~~~~~~~~
/nix/store/cmjirs6g57ddbyjglwic2g2cjrwy3ppr-gcc-15.3.0/include/c++/15.3.0/bits/stl_pair.h:99:12: note: declaration of 'struct std::array<std::pair<double, double>, 20>'
   99 |     struct array;
      |            ^~~~~
/build/source/lib/src/phy/rf/rf_uhd_imp.cc:207:36: error: variable 'std::array<__complex__ float, 65536> zero_mem' has initializer but incomplete type
  207 | static std::array<cf_t, 64 * 1024> zero_mem  = {}; // For transmitting zeros
      |                                    ^~~~~~~~
/build/source/lib/src/phy/rf/rf_uhd_imp.cc:38:1: note: 'std::array' is defined in header '<array>'; this is probably fixable by adding '#include <array>'
   37 | #include "rf_uhd_imp.h"
  +++ |+#include <array>
   38 | 
/build/source/lib/src/phy/rf/rf_uhd_imp.cc:208:36: error: variable 'std::array<__complex__ float, 65536> dummy_mem' has initializer but incomplete type
  208 | static std::array<cf_t, 64 * 1024> dummy_mem = {}; // For receiving
      |                                    ^~~~~~~~~
/build/source/lib/src/phy/rf/rf_uhd_imp.cc:208:36: note: 'std::array' is defined in header '<array>'; this is probably fixable by adding '#include <array>'
```
CC @hexagonal-sun & @felbinger .
