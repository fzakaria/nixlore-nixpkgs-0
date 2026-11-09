From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icinga2-agent: 2.16.3 -> 2.16.6
Date: Mon, 09 Nov 2026 16:46:39 +0000
Message-ID: <583376.r5829303770@nixpkgs.nixlore.dev>
In-Reply-To: <583376@nixpkgs.nixlore.dev>
References: <583376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583376#pullrequestreview-5829303770
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -j1 --cores 1 --no-out-link -E 'with import ./. {}; (icinga2.override { withMysql = false; withPostgresql = false; withChecker = false; withCompat = false; withLivestatus = false; withNotification = false; withPerfdata = false; withIcingadb = false; withOtel = true; }).overrideAttrs (old: { cmakeFlags = old.cmakeFlags ++ [ "-DICINGA2_UNITY_BUILD=OFF" ]; })'` fails to build this PR:

error message
```
[ 81%] Building CXX object lib/otel/CMakeFiles/otel.dir/otel.cpp.o
In file included from /build/source/lib/otel/otel.hpp:6,
                 from /build/source/lib/otel/otel.cpp:4:
/build/source/lib/base/io-engine.hpp:200:37: warning: 'boost::asio::deadline_timer' is deprecated: Use system_timer [-Wdeprecated-declarations]
  200 |         boost::asio::deadline_timer m_Timer;
      |                                     ^~~~~~~
In file included from /build/source/lib/base/io-engine.hpp:23:
/nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev/include/boost/asio/deadline_timer.hpp:37:56: note: declared here
   37 | typedef basic_deadline_timer<boost::posix_time::ptime> deadline_timer;
      |                                                        ^~~~~~~~~~~~~~
/build/source/lib/base/io-engine.hpp:247:36: warning: 'boost::asio::deadline_timer' is deprecated: Use system_timer [-Wdeprecated-declarations]
  247 |         using Timer = boost::asio::deadline_timer;
      |                                    ^~~~~~~~~~~~~~
/nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev/include/boost/asio/deadline_timer.hpp:37:56: note: declared here
   37 | typedef basic_deadline_timer<boost::posix_time::ptime> deadline_timer;
      |                                                        ^~~~~~~~~~~~~~
/build/source/lib/base/io-engine.hpp:247:50: warning: 'boost::asio::deadline_timer' is deprecated: Use system_timer [-Wdeprecated-declarations]
  247 |         using Timer = boost::asio::deadline_timer;
      |                                                  ^
/nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev/include/boost/asio/deadline_timer.hpp:37:56: note: declared here
   37 | typedef basic_deadline_timer<boost::posix_time::ptime> deadline_timer;
      |                                                        ^~~~~~~~~~~~~~
In file included from /build/source/lib/remote/httpmessage.hpp:11,
                 from /build/source/lib/otel/otel.hpp:11:
/build/source/lib/remote/httpserverconnection.hpp:61:37: warning: 'boost::asio::deadline_timer' is deprecated: Use system_timer [-Wdeprecated-declarations]
   61 |         boost::asio::deadline_timer m_CheckLivenessTimer;
      |                                     ^~~~~~~~~~~~~~~~~~~~
/nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev/include/boost/asio/deadline_timer.hpp:37:56: note: declared here
   37 | typedef basic_deadline_timer<boost::posix_time::ptime> deadline_timer;
      |                                                        ^~~~~~~~~~~~~~
In file included from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/numeric/int128.h:41,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/strings/internal/str_format/arg.h:36,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/strings/str_format.h:84,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/crc/crc32c.h:32,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/crc/internal/crc_cord_state.h:23,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/strings/cord.h:82,
                 from /nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/io/coded_stream.h:113,
                 from /build/source/build/lib/otel/opentelemetry/proto/collector/metrics/v1/metrics_service.pb.h:21,
                 from /build/source/lib/otel/otel.hpp:12:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:60:12: error: 'partial_ordering' has not been declared in 'std'
   60 | using std::partial_ordering;
      |            ^~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:61:12: error: 'strong_ordering' has not been declared in 'std'
   61 | using std::strong_ordering;
      |            ^~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:62:12: error: 'weak_ordering' has not been declared in 'std'
   62 | using std::weak_ordering;
      |            ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:455:56: error: 'weak_ordering' in namespace 'absl' does not name a type
  455 | constexpr bool compare_result_as_less_than(const absl::weak_ordering r) {
      |                                                        ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:469:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  469 | constexpr absl::weak_ordering compare_result_as_ordering(const Int c) {
      |                 ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:474:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  474 | constexpr absl::weak_ordering compare_result_as_ordering(
      |                 ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:484:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  484 | constexpr absl::weak_ordering do_three_way_comparison(const Compare& compare,
      |                 ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:493:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  493 | constexpr absl::weak_ordering do_three_way_comparison(const Compare& compare,
      |                 ^~~~~~~~~~~~~
In file included from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:66,
                 from /nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:36,
                 from /build/source/build/lib/otel/opentelemetry/proto/collector/metrics/v1/metrics_service.pb.h:29:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:106:64: error: 'weak_ordering' is not a member of 'absl'
  106 |     std::is_convertible<compare_result_t<Compare, T, T>, absl::weak_ordering>;
      |                                                                ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:106:77: error: template argument 2 is invalid
  106 |     std::is_convertible<compare_result_t<Compare, T, T>, absl::weak_ordering>;
      |                                                                             ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:122:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  122 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:127:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  127 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:131:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  131 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:135:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  135 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:154:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  154 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:159:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  159 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:163:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  163 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:167:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  167 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:253:54: error: 'weak_ordering' is not a member of 'absl' [-Wtemplate-body]
  253 |                                                absl::weak_ordering>,
      |                                                      ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:253:67: error: template argument 2 is invalid [-Wtemplate-body]
  253 |                                                absl::weak_ordering>,
      |                                                                   ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:254:29: error: template argument 1 is invalid [-Wtemplate-body]
  254 |                          int> = 0>
      |                             ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:255:11: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  255 |     absl::weak_ordering operator()(const T& lhs, const U& rhs) const {
      |           ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In function 'constexpr bool absl::lts_20260817::container_internal::compare_has_valid_result_type()':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:346:59: error: 'weak_ordering' is not a member of 'absl' [-Wtemplate-body]
  346 |          std::is_convertible_v<compare_result_type, absl::weak_ordering>;
      |                                                           ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:346:72: error: template argument 2 is invalid [-Wtemplate-body]
  346 |          std::is_convertible_v<compare_result_type, absl::weak_ordering>;
      |                                                                        ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: At global scope:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:394:29: error: 'btree_is_key_compare_to' does not name a type [-Wtemplate-body]
  394 |   using is_key_compare_to = btree_is_key_compare_to<key_compare, Key>;
      |                             ^~~~~~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:791:27: error: 'btree_is_key_compare_to' was not declared in this scope; did you mean 'is_key_compare_to'? [-Wtemplate-body]
  791 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                           ^~~~~~~~~~~~~~~~~~~~~~~
      |                           is_key_compare_to
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:791:68: error: wrong number of template arguments (3, should be 2) [-Wtemplate-body]
  791 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                    ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:468:8: note: provided for 'template<class V, bool IsCompareTo> struct absl::lts_20260817::container_internal::SearchResult'
  468 | struct SearchResult {
      |        ^~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:791:76: error: expected initializer before '>' token [-Wtemplate-body]
  791 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                            ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:798:27: error: 'btree_is_key_compare_to' was not declared in this scope; did you mean 'is_key_compare_to'? [-Wtemplate-body]
  798 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                           ^~~~~~~~~~~~~~~~~~~~~~~
      |                           is_key_compare_to
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:798:68: error: wrong number of template arguments (3, should be 2) [-Wtemplate-body]
  798 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                    ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:468:8: note: provided for 'template<class V, bool IsCompareTo> struct absl::lts_20260817::container_internal::SearchResult'
  468 | struct SearchResult {
      |        ^~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:798:76: error: expected initializer before '>' token [-Wtemplate-body]
  798 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                            ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In member function 'absl::lts_20260817::container_internal::SearchResult<typename Params::size_type, true> absl::lts_20260817::container_internal::btree_node<Params>::linear_search_impl(const K&, size_type, size_type, const Compare&, std::true_type) const':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:826:19: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  826 |       const absl::weak_ordering c = comp(key(s), k);
      |                   ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:827:11: error: 'c' was not declared in this scope [-Wtemplate-body]
  827 |       if (c == 0) {
      |           ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In member function 'absl::lts_20260817::container_internal::SearchResult<typename Params::size_type, true> absl::lts_20260817::container_internal::btree_node<Params>::binary_search_impl(const K&, size_type, size_type, const CompareTo&, std::true_type) const':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:864:21: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  864 |         const absl::weak_ordering c = comp(key(mid), k);
      |                     ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:865:13: error: 'c' was not declared in this scope [-Wtemplate-body]
  865 |         if (c < 0) {
      |             ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:881:21: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  881 |         const absl::weak_ordering c = comp(key(mid), k);
      |                     ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:882:13: error: 'c' was not declared in this scope [-Wtemplate-body]
  882 |         if (c < 0) {
      |             ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In lambda function:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:906:19: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  906 |       const absl::weak_ordering cmp =
      |                   ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:908:14: error: 'cmp' was not declared in this scope; did you mean 'comp'? [-Wtemplate-body]
  908 |       return cmp < 0 ? -1 : cmp > 0 ? 1 : 0;
      |              ^~~
      |              comp
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'struct absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:885:8:   required from 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  885 | struct map_params_impl
      |        ^~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1342:9:   required from 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >'
 1342 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
  382 |       std::conditional_t<!compare_has_valid_result_type<Compare, Key>(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1342:9: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1342 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree_node<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1343:9:   required from 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >'
 1343 |   using field_type = typename node_type::field_type;
      |         ^~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:496:9: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  496 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:777:53: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  777 |   SearchResult<size_type, is_key_compare_to::value> lower_bound(
      |                                                     ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1776:52: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1776 |   SearchResult<iterator, is_key_compare_to::value> internal_locate(
      |                                                    ^~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1781:52: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1781 |   SearchResult<iterator, is_key_compare_to::value> internal_lower_bound(
      |                                                    ^~~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'constexpr const bool absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >::kIsKeyCompareStringAdapted':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:390:53:   required from 'constexpr const bool absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >::kIsKeyCompareTransparent'
  390 |       IsTransparent<original_key_compare>::value || kIsKeyCompareStringAdapted;
      |                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:49:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   49 |   using key_arg =
      |         ^~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
  382 |       std::conditional_t<!compare_has_valid_result_type<Compare, Key>(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
In file included from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:67:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h: In instantiation of 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:287:9: error: no type named 'is_key_compare_to' in 'using absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >::params_type = using absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >::params_type = struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>' {aka 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'}
  287 |   using is_key_compare_to = typename params_type::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h: In instantiation of 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>':
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:296:15: error: 'insert_or_assign' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  296 |   using Base::insert_or_assign;
      |               ^~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:354:15: error: 'try_emplace' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  354 |   using Base::try_emplace;
      |               ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:421:15: error: 'at' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  421 |   using Base::at;
      |               ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:432:15: error: 'contains' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  432 |   using Base::contains;
      |               ^~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:444:15: error: 'count' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  444 |   using Base::count;
      |               ^~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:450:15: error: 'equal_range' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  450 |   using Base::equal_range;
      |               ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:461:15: error: 'find' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  461 |   using Base::find;
      |               ^~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:473:15: error: 'lower_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  473 |   using Base::lower_bound;
      |               ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:485:15: error: 'upper_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  485 |   using Base::upper_bound;
      |               ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:502:24: error: 'operator[]' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  502 |   using Base::operator[];
      |                        ^
make[2]: *** [lib/otel/CMakeFiles/otel.dir/build.make:107: lib/otel/CMakeFiles/otel.dir/otel.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1971: lib/otel/CMakeFiles/otel.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
error: Cannot build '/nix/store/16a83aiq3gw4a1ny8gaa0x2y395b1hdq-icinga2-2.16.6.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/c5jfh50aprwi676k29q6x2ihwrjwnwdc-icinga2-2.16.6-doc
         /nix/store/pgpmli0lxmrw1a5wc56v6zpm0cpmx20s-icinga2-2.16.6
       Last 25 log lines:
       >       |               ^~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:432:15: error: 'contains' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   432 |   using Base::contains;
       >       |               ^~~~~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:444:15: error: 'count' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   444 |   using Base::count;
       >       |               ^~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:450:15: error: 'equal_range' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   450 |   using Base::equal_range;
       >       |               ^~~~~~~~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:461:15: error: 'find' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   461 |   using Base::find;
       >       |               ^~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:473:15: error: 'lower_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   473 |   using Base::lower_bound;
       >       |               ^~~~~~~~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:485:15: error: 'upper_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   485 |   using Base::upper_bound;
       >       |               ^~~~~~~~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:502:24: error: 'operator[]' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   502 |   using Base::operator[];
       >       |                        ^
       > make[2]: *** [lib/otel/CMakeFiles/otel.dir/build.make:107: lib/otel/CMakeFiles/otel.dir/otel.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1971: lib/otel/CMakeFiles/otel.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix-store -l /nix/store/16a83aiq3gw4a1ny8gaa0x2y395b1hdq-icinga2-2.16.6.drv
```
But master fails as well, so what:

error message
```
[ 82%] Building CXX object lib/otel/CMakeFiles/otel.dir/otel.cpp.o
In file included from /build/source/lib/otel/otel.hpp:6,
                 from /build/source/lib/otel/otel.cpp:4:
/build/source/lib/base/io-engine.hpp:200:37: warning: 'boost::asio::deadline_timer' is deprecated: Use system_timer [-Wdeprecated-declarations]
  200 |         boost::asio::deadline_timer m_Timer;
      |                                     ^~~~~~~
In file included from /build/source/lib/base/io-engine.hpp:23:
/nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev/include/boost/asio/deadline_timer.hpp:37:56: note: declared here
   37 | typedef basic_deadline_timer<boost::posix_time::ptime> deadline_timer;
      |                                                        ^~~~~~~~~~~~~~
/build/source/lib/base/io-engine.hpp:247:36: warning: 'boost::asio::deadline_timer' is deprecated: Use system_timer [-Wdeprecated-declarations]
  247 |         using Timer = boost::asio::deadline_timer;
      |                                    ^~~~~~~~~~~~~~
/nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev/include/boost/asio/deadline_timer.hpp:37:56: note: declared here
   37 | typedef basic_deadline_timer<boost::posix_time::ptime> deadline_timer;
      |                                                        ^~~~~~~~~~~~~~
/build/source/lib/base/io-engine.hpp:247:50: warning: 'boost::asio::deadline_timer' is deprecated: Use system_timer [-Wdeprecated-declarations]
  247 |         using Timer = boost::asio::deadline_timer;
      |                                                  ^
/nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev/include/boost/asio/deadline_timer.hpp:37:56: note: declared here
   37 | typedef basic_deadline_timer<boost::posix_time::ptime> deadline_timer;
      |                                                        ^~~~~~~~~~~~~~
In file included from /build/source/lib/remote/httpmessage.hpp:11,
                 from /build/source/lib/otel/otel.hpp:11:
/build/source/lib/remote/httpserverconnection.hpp:61:37: warning: 'boost::asio::deadline_timer' is deprecated: Use system_timer [-Wdeprecated-declarations]
   61 |         boost::asio::deadline_timer m_CheckLivenessTimer;
      |                                     ^~~~~~~~~~~~~~~~~~~~
/nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev/include/boost/asio/deadline_timer.hpp:37:56: note: declared here
   37 | typedef basic_deadline_timer<boost::posix_time::ptime> deadline_timer;
      |                                                        ^~~~~~~~~~~~~~
In file included from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/numeric/int128.h:41,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/strings/internal/str_format/arg.h:36,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/strings/str_format.h:84,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/crc/crc32c.h:32,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/crc/internal/crc_cord_state.h:23,
                 from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/strings/cord.h:82,
                 from /nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/io/coded_stream.h:113,
                 from /build/source/build/lib/otel/opentelemetry/proto/collector/metrics/v1/metrics_service.pb.h:21,
                 from /build/source/lib/otel/otel.hpp:12:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:60:12: error: 'partial_ordering' has not been declared in 'std'
   60 | using std::partial_ordering;
      |            ^~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:61:12: error: 'strong_ordering' has not been declared in 'std'
   61 | using std::strong_ordering;
      |            ^~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:62:12: error: 'weak_ordering' has not been declared in 'std'
   62 | using std::weak_ordering;
      |            ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:455:56: error: 'weak_ordering' in namespace 'absl' does not name a type
  455 | constexpr bool compare_result_as_less_than(const absl::weak_ordering r) {
      |                                                        ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:469:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  469 | constexpr absl::weak_ordering compare_result_as_ordering(const Int c) {
      |                 ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:474:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  474 | constexpr absl::weak_ordering compare_result_as_ordering(
      |                 ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:484:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  484 | constexpr absl::weak_ordering do_three_way_comparison(const Compare& compare,
      |                 ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:493:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  493 | constexpr absl::weak_ordering do_three_way_comparison(const Compare& compare,
      |                 ^~~~~~~~~~~~~
In file included from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:66,
                 from /nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:36,
                 from /build/source/build/lib/otel/opentelemetry/proto/collector/metrics/v1/metrics_service.pb.h:29:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:106:64: error: 'weak_ordering' is not a member of 'absl'
  106 |     std::is_convertible<compare_result_t<Compare, T, T>, absl::weak_ordering>;
      |                                                                ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:106:77: error: template argument 2 is invalid
  106 |     std::is_convertible<compare_result_t<Compare, T, T>, absl::weak_ordering>;
      |                                                                             ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:122:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  122 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:127:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  127 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:131:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  131 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:135:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  135 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:154:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  154 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:159:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  159 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:163:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  163 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:167:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  167 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:253:54: error: 'weak_ordering' is not a member of 'absl' [-Wtemplate-body]
  253 |                                                absl::weak_ordering>,
      |                                                      ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:253:67: error: template argument 2 is invalid [-Wtemplate-body]
  253 |                                                absl::weak_ordering>,
      |                                                                   ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:254:29: error: template argument 1 is invalid [-Wtemplate-body]
  254 |                          int> = 0>
      |                             ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:255:11: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  255 |     absl::weak_ordering operator()(const T& lhs, const U& rhs) const {
      |           ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In function 'constexpr bool absl::lts_20260817::container_internal::compare_has_valid_result_type()':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:346:59: error: 'weak_ordering' is not a member of 'absl' [-Wtemplate-body]
  346 |          std::is_convertible_v<compare_result_type, absl::weak_ordering>;
      |                                                           ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:346:72: error: template argument 2 is invalid [-Wtemplate-body]
  346 |          std::is_convertible_v<compare_result_type, absl::weak_ordering>;
      |                                                                        ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: At global scope:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:394:29: error: 'btree_is_key_compare_to' does not name a type [-Wtemplate-body]
  394 |   using is_key_compare_to = btree_is_key_compare_to<key_compare, Key>;
      |                             ^~~~~~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:791:27: error: 'btree_is_key_compare_to' was not declared in this scope; did you mean 'is_key_compare_to'? [-Wtemplate-body]
  791 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                           ^~~~~~~~~~~~~~~~~~~~~~~
      |                           is_key_compare_to
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:791:68: error: wrong number of template arguments (3, should be 2) [-Wtemplate-body]
  791 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                    ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:468:8: note: provided for 'template<class V, bool IsCompareTo> struct absl::lts_20260817::container_internal::SearchResult'
  468 | struct SearchResult {
      |        ^~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:791:76: error: expected initializer before '>' token [-Wtemplate-body]
  791 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                            ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:798:27: error: 'btree_is_key_compare_to' was not declared in this scope; did you mean 'is_key_compare_to'? [-Wtemplate-body]
  798 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                           ^~~~~~~~~~~~~~~~~~~~~~~
      |                           is_key_compare_to
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:798:68: error: wrong number of template arguments (3, should be 2) [-Wtemplate-body]
  798 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                    ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:468:8: note: provided for 'template<class V, bool IsCompareTo> struct absl::lts_20260817::container_internal::SearchResult'
  468 | struct SearchResult {
      |        ^~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:798:76: error: expected initializer before '>' token [-Wtemplate-body]
  798 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                            ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In member function 'absl::lts_20260817::container_internal::SearchResult<typename Params::size_type, true> absl::lts_20260817::container_internal::btree_node<Params>::linear_search_impl(const K&, size_type, size_type, const Compare&, std::true_type) const':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:826:19: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  826 |       const absl::weak_ordering c = comp(key(s), k);
      |                   ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:827:11: error: 'c' was not declared in this scope [-Wtemplate-body]
  827 |       if (c == 0) {
      |           ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In member function 'absl::lts_20260817::container_internal::SearchResult<typename Params::size_type, true> absl::lts_20260817::container_internal::btree_node<Params>::binary_search_impl(const K&, size_type, size_type, const CompareTo&, std::true_type) const':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:864:21: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  864 |         const absl::weak_ordering c = comp(key(mid), k);
      |                     ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:865:13: error: 'c' was not declared in this scope [-Wtemplate-body]
  865 |         if (c < 0) {
      |             ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:881:21: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  881 |         const absl::weak_ordering c = comp(key(mid), k);
      |                     ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:882:13: error: 'c' was not declared in this scope [-Wtemplate-body]
  882 |         if (c < 0) {
      |             ^
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In lambda function:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:906:19: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  906 |       const absl::weak_ordering cmp =
      |                   ^~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:908:14: error: 'cmp' was not declared in this scope; did you mean 'comp'? [-Wtemplate-body]
  908 |       return cmp < 0 ? -1 : cmp > 0 ? 1 : 0;
      |              ^~~
      |              comp
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'struct absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:885:8:   required from 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  885 | struct map_params_impl
      |        ^~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1342:9:   required from 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >'
 1342 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
  382 |       std::conditional_t<!compare_has_valid_result_type<Compare, Key>(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1342:9: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1342 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree_node<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1343:9:   required from 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >'
 1343 |   using field_type = typename node_type::field_type;
      |         ^~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:496:9: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  496 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:777:53: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  777 |   SearchResult<size_type, is_key_compare_to::value> lower_bound(
      |                                                     ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1776:52: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1776 |   SearchResult<iterator, is_key_compare_to::value> internal_locate(
      |                                                    ^~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1781:52: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1781 |   SearchResult<iterator, is_key_compare_to::value> internal_lower_bound(
      |                                                    ^~~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'constexpr const bool absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >::kIsKeyCompareStringAdapted':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:390:53:   required from 'constexpr const bool absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >::kIsKeyCompareTransparent'
  390 |       IsTransparent<original_key_compare>::value || kIsKeyCompareStringAdapted;
      |                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:49:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   49 |   using key_arg =
      |         ^~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
  382 |       std::conditional_t<!compare_has_valid_result_type<Compare, Key>(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
In file included from /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:67:
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h: In instantiation of 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >':
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:287:9: error: no type named 'is_key_compare_to' in 'using absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >::params_type = using absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >::params_type = struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>' {aka 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'}
  287 |   using is_key_compare_to = typename params_type::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h: In instantiation of 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>':
/nix/store/d1lwbrzpw784x48jiz5xjb7xhg62ja2z-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:296:15: error: 'insert_or_assign' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  296 |   using Base::insert_or_assign;
      |               ^~~~~~~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:354:15: error: 'try_emplace' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  354 |   using Base::try_emplace;
      |               ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:421:15: error: 'at' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  421 |   using Base::at;
      |               ^~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:432:15: error: 'contains' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  432 |   using Base::contains;
      |               ^~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:444:15: error: 'count' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  444 |   using Base::count;
      |               ^~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:450:15: error: 'equal_range' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  450 |   using Base::equal_range;
      |               ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:461:15: error: 'find' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  461 |   using Base::find;
      |               ^~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:473:15: error: 'lower_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  473 |   using Base::lower_bound;
      |               ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:485:15: error: 'upper_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  485 |   using Base::upper_bound;
      |               ^~~~~~~~~~~
/nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:502:24: error: 'operator[]' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  502 |   using Base::operator[];
      |                        ^
make[2]: *** [lib/otel/CMakeFiles/otel.dir/build.make:107: lib/otel/CMakeFiles/otel.dir/otel.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1971: lib/otel/CMakeFiles/otel.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
error: Cannot build '/nix/store/hb7hb7058hqh39b8lfxlvs643agdkbnn-icinga2-2.16.3.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/k1yl43bjsam6069dlwrh2nzp8pkd8sff-icinga2-2.16.3
         /nix/store/q93sbng9f1p0mag121hfcw9zbjxkhwgk-icinga2-2.16.3-doc
       Last 25 log lines:
       >       |               ^~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:432:15: error: 'contains' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   432 |   using Base::contains;
       >       |               ^~~~~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:444:15: error: 'count' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   444 |   using Base::count;
       >       |               ^~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:450:15: error: 'equal_range' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   450 |   using Base::equal_range;
       >       |               ^~~~~~~~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:461:15: error: 'find' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   461 |   using Base::find;
       >       |               ^~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:473:15: error: 'lower_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   473 |   using Base::lower_bound;
       >       |               ^~~~~~~~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:485:15: error: 'upper_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   485 |   using Base::upper_bound;
       >       |               ^~~~~~~~~~~
       > /nix/store/1mn9ma43iqv2aqd26xz7mvbi6g80gjkj-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:502:24: error: 'operator[]' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
       >   502 |   using Base::operator[];
       >       |                        ^
       > make[2]: *** [lib/otel/CMakeFiles/otel.dir/build.make:107: lib/otel/CMakeFiles/otel.dir/otel.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1971: lib/otel/CMakeFiles/otel.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix-store -l /nix/store/hb7hb7058hqh39b8lfxlvs643agdkbnn-icinga2-2.16.3.drv
```
In contrast, `nix-build -j1 --cores 1 --no-out-link -E 'with import ./. {}; (icinga2.override { withOtel = false; }).overrideAttrs (old: { cmakeFlags = old.cmakeFlags ++ [ "-DICINGA2_UNITY_BUILD=OFF" ]; })'` successfully builds the master, as well as this PR.

So, given you already have to turn off otel to build Icinga 2, this PR does exactly what it's supposed to do. Bumping the version is important for [security reasons](https://icinga.com/blog/icinga-2-v2-16-6-and-icinga-web-v2-14-1/) and enables us to fix the build using this upstream PR:

* https://github.com/Icinga/icinga2/pull/11093

Reviewed-by: Al2Klimov <Al2Klimov@users.noreply.github.com>
