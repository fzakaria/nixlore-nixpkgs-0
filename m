From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tracy
Date: Thu, 01 Oct 2026 09:40:25 +0000
Message-ID: <568965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568965
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempt to build tracy 0.13.1 on nixos-unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347287904

### Relevant log output
```console
/build/tracy/cmake/../server/tracy_robin_hood.h:1399:38: error: 'uint8_t' does not name a type [-Wtemplate-body]
 1399 |             mInfo[idx] = static_cast<uint8_t>(mInfo[idx + 1] - mInfoInc);
      |                                      ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1399:38: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:1404:9: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1404 |         mInfo[idx] = 0;
      |         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'size_t tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::findIdx(const Other&) const':
/build/tracy/cmake/../server/tracy_robin_hood.h:1415:9: error: 'InfoType' was not declared in this scope [-Wtemplate-body]
 1415 |         InfoType info{};
      |         ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1416:30: error: 'info' was not declared in this scope [-Wtemplate-body]
 1416 |         keyToIdx(key, &idx, &info);
      |                              ^~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1420:25: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1420 |             if (info == mInfo[idx] &&
      |                         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1425:25: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1425 |             if (info == mInfo[idx] &&
      |                         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1430:26: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1430 |         } while (info <= mInfo[idx]);
      |                          ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'void tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::insert_move(Node&&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1452:9: error: 'InfoType' was not declared in this scope [-Wtemplate-body]
 1452 |         InfoType info{};
      |         ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1453:44: error: 'info' was not declared in this scope [-Wtemplate-body]
 1453 |         keyToIdx(keyval.getFirst(), &idx, &info);
      |                                            ^~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1456:24: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1456 |         while (info <= mInfo[idx]) {
      |                        ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1458:21: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 1458 |             info += mInfoInc;
      |                     ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1463:49: error: 'uint8_t' does not name a type [-Wtemplate-body]
 1463 |         auto const insertion_info = static_cast<uint8_t>(info);
      |                                                 ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1463:49: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:1464:50: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 1464 |         if (ROBIN_HOOD_UNLIKELY(insertion_info + mInfoInc > 0xFF)) {
      |                                                  ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:182:61: note: in definition of macro 'ROBIN_HOOD_UNLIKELY'
  182 | #    define ROBIN_HOOD_UNLIKELY(condition) __builtin_expect(condition, 0)
      |                                                             ^~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1469:21: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1469 |         while (0 != mInfo[idx]) {
      |                     ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1482:9: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1482 |         mInfo[insertion_idx] = insertion_info;
      |         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In constructor 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Table(tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>&&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1534:13: error: 'mHashMultiplier' was not declared in this scope; did you mean 'nextHashMultiplier'? [-Wtemplate-body]
 1534 |             mHashMultiplier = std::move(o.mHashMultiplier);
      |             ^~~~~~~~~~~~~~~
      |             nextHashMultiplier
/build/tracy/cmake/../server/tracy_robin_hood.h:1536:13: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1536 |             mInfo = std::move(o.mInfo);
      |             ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1540:13: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 1540 |             mInfoInc = std::move(o.mInfoInc);
      |             ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1541:13: error: 'mInfoHashShift' was not declared in this scope [-Wtemplate-body]
 1541 |             mInfoHashShift = std::move(o.mInfoHashShift);
      |             ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>& tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::operator=(tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>&&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1553:17: error: 'mHashMultiplier' was not declared in this scope; did you mean 'nextHashMultiplier'? [-Wtemplate-body]
 1553 |                 mHashMultiplier = std::move(o.mHashMultiplier);
      |                 ^~~~~~~~~~~~~~~
      |                 nextHashMultiplier
/build/tracy/cmake/../server/tracy_robin_hood.h:1555:17: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1555 |                 mInfo = std::move(o.mInfo);
      |                 ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1559:17: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 1559 |                 mInfoInc = std::move(o.mInfoInc);
      |                 ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1560:17: error: 'mInfoHashShift' was not declared in this scope [-Wtemplate-body]
 1560 |                 mInfoHashShift = std::move(o.mInfoHashShift);
      |                 ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In copy constructor 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Table(const tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1589:13: error: 'mHashMultiplier' was not declared in this scope; did you mean 'nextHashMultiplier'? [-Wtemplate-body]
 1589 |             mHashMultiplier = o.mHashMultiplier;
      |             ^~~~~~~~~~~~~~~
      |             nextHashMultiplier
/build/tracy/cmake/../server/tracy_robin_hood.h:1593:13: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1593 |             mInfo = reinterpret_cast<uint8_t*>(mKeyVals + numElementsWithBuffer);
      |             ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1593:38: error: 'uint8_t' does not name a type [-Wtemplate-body]
 1593 |             mInfo = reinterpret_cast<uint8_t*>(mKeyVals + numElementsWithBuffer);
      |                                      ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1593:38: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:1593:45: error: expected '>' before '*' token [-Wtemplate-body]
 1593 |             mInfo = reinterpret_cast<uint8_t*>(mKeyVals + numElementsWithBuffer);
      |                                             ^
/build/tracy/cmake/../server/tracy_robin_hood.h:1597:13: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 1597 |             mInfoInc = o.mInfoInc;
      |             ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1598:13: error: 'mInfoHashShift' was not declared in this scope [-Wtemplate-body]
 1598 |             mInfoHashShift = o.mInfoHashShift;
      |             ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>& tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::operator=(const tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1651:13: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1651 |             mInfo = reinterpret_cast<uint8_t*>(mKeyVals + numElementsWithBuffer);
      |             ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1651:38: error: 'uint8_t' does not name a type [-Wtemplate-body]
 1651 |             mInfo = reinterpret_cast<uint8_t*>(mKeyVals + numElementsWithBuffer);
      |                                      ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1651:38: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:1651:45: error: expected '>' before '*' token [-Wtemplate-body]
 1651 |             mInfo = reinterpret_cast<uint8_t*>(mKeyVals + numElementsWithBuffer);
      |                                             ^
/build/tracy/cmake/../server/tracy_robin_hood.h:1657:9: error: 'mHashMultiplier' was not declared in this scope; did you mean 'nextHashMultiplier'? [-Wtemplate-body]
 1657 |         mHashMultiplier = o.mHashMultiplier;
      |         ^~~~~~~~~~~~~~~
      |         nextHashMultiplier
/build/tracy/cmake/../server/tracy_robin_hood.h:1661:9: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 1661 |         mInfoInc = o.mInfoInc;
      |         ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1662:9: error: 'mInfoHashShift' was not declared in this scope [-Wtemplate-body]
 1662 |         mInfoHashShift = o.mInfoHashShift;
      |         ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'void tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::clear()':
/build/tracy/cmake/../server/tracy_robin_hood.h:1688:9: error: 'uint8_t' was not declared in this scope [-Wtemplate-body]
 1688 |         uint8_t const z = 0;
      |         ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1688:9: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:1689:19: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1689 |         std::fill(mInfo, mInfo + calcNumBytesInfo(numElementsWithBuffer), z);
      |                   ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1689:75: error: 'z' was not declared in this scope [-Wtemplate-body]
 1689 |         std::fill(mInfo, mInfo + calcNumBytesInfo(numElementsWithBuffer), z);
      |                                                                           ^
/build/tracy/cmake/../server/tracy_robin_hood.h:1692:9: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 1692 |         mInfoInc = InitialInfoInc;
      |         ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1692:20: error: 'InitialInfoInc' was not declared in this scope [-Wtemplate-body]
 1692 |         mInfoInc = InitialInfoInc;
      |                    ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1693:9: error: 'mInfoHashShift' was not declared in this scope [-Wtemplate-body]
 1693 |         mInfoHashShift = InitialInfoHashShift;
      |         ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1693:26: error: 'InitialInfoHashShift' was not declared in this scope [-Wtemplate-body]
 1693 |         mInfoHashShift = InitialInfoHashShift;
      |                          ^~~~~~~~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'std::pair<tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<false>, bool> tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::emplace(Args&& ...)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1813:70: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1813 |         return std::make_pair(iterator(mKeyVals + idxAndState.first, mInfo + idxAndState.first),
      |                                                                      ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'size_t tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::count(const key_type&) const':
/build/tracy/cmake/../server/tracy_robin_hood.h:1890:65: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1890 |         if (kv != reinterpret_cast_no_cast_align_warning<Node*>(mInfo)) {
      |                                                                 ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'typename std::enable_if<Self_::is_transparent, long unsigned int>::type tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::count(const OtherKey&) const':
/build/tracy/cmake/../server/tracy_robin_hood.h:1901:65: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1901 |         if (kv != reinterpret_cast_no_cast_align_warning<Node*>(mInfo)) {
      |                                                                 ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'typename std::enable_if<(! std::is_void<_Yp>::value), Q&>::type tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::at(const key_type&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1924:65: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1924 |         if (kv == reinterpret_cast_no_cast_align_warning<Node*>(mInfo)) {
      |                                                                 ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'typename std::enable_if<(! std::is_void<_Yp>::value), const Q&>::type tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::at(const key_type&) const':
/build/tracy/cmake/../server/tracy_robin_hood.h:1937:65: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1937 |         if (kv == reinterpret_cast_no_cast_align_warning<Node*>(mInfo)) {
      |                                                                 ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::const_iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::find(const key_type&) const':
/build/tracy/cmake/../server/tracy_robin_hood.h:1946:47: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1946 |         return const_iterator{mKeyVals + idx, mInfo + idx};
      |                                               ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::const_iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::find(const OtherKey&, tracy::is_transparent_tag) const':
/build/tracy/cmake/../server/tracy_robin_hood.h:1953:47: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1953 |         return const_iterator{mKeyVals + idx, mInfo + idx};
      |                                               ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'typename std::enable_if<Self_::is_transparent, tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<true> >::type tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::find(const OtherKey&) const':
/build/tracy/cmake/../server/tracy_robin_hood.h:1962:47: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1962 |         return const_iterator{mKeyVals + idx, mInfo + idx};
      |                                               ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::find(const key_type&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1968:41: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1968 |         return iterator{mKeyVals + idx, mInfo + idx};
      |                                         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::find(const OtherKey&, tracy::is_transparent_tag)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1975:41: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1975 |         return iterator{mKeyVals + idx, mInfo + idx};
      |                                         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'typename std::enable_if<Self_::is_transparent, tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<false> >::type tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::find(const OtherKey&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:1982:41: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1982 |         return iterator{mKeyVals + idx, mInfo + idx};
      |                                         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::begin()':
/build/tracy/cmake/../server/tracy_robin_hood.h:1990:35: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 1990 |         return iterator(mKeyVals, mInfo, fast_forward_tag{});
      |                                   ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::const_iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::cbegin() const':
/build/tracy/cmake/../server/tracy_robin_hood.h:2001:41: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2001 |         return const_iterator(mKeyVals, mInfo, fast_forward_tag{});
      |                                         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::end()':
/build/tracy/cmake/../server/tracy_robin_hood.h:2008:71: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2008 |         return iterator{reinterpret_cast_no_cast_align_warning<Node*>(mInfo), nullptr};
      |                                                                       ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::const_iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::cend() const':
/build/tracy/cmake/../server/tracy_robin_hood.h:2016:77: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2016 |         return const_iterator{reinterpret_cast_no_cast_align_warning<Node*>(mInfo), nullptr};
      |                                                                             ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::erase(const_iterator)':
/build/tracy/cmake/../server/tracy_robin_hood.h:2023:75: error: 'uint8_t' does not name a type [-Wtemplate-body]
 2023 |         return erase(iterator{const_cast<Node*>(pos.mKeyVals), const_cast<uint8_t*>(pos.mInfo)});
      |                                                                           ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2023:75: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:2023:82: error: expected '>' before '*' token [-Wtemplate-body]
 2023 |         return erase(iterator{const_cast<Node*>(pos.mKeyVals), const_cast<uint8_t*>(pos.mInfo)});
      |                                                                                  ^
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'size_t tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::erase(const key_type&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:2047:9: error: 'InfoType' was not declared in this scope [-Wtemplate-body]
 2047 |         InfoType info{};
      |         ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2048:30: error: 'info' was not declared in this scope [-Wtemplate-body]
 2048 |         keyToIdx(key, &idx, &info);
      |                              ^~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2052:25: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2052 |             if (info == mInfo[idx] && WKeyEqual::operator()(key, mKeyVals[idx].getFirst())) {
      |                         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2058:26: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2058 |         } while (info <= mInfo[idx]);
      |                          ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'size_t tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::calcNumBytesInfo(size_t) const':
/build/tracy/cmake/../server/tracy_robin_hood.h:2142:37: error: 'uint64_t' was not declared in this scope [-Wtemplate-body]
 2142 |         return numElements + sizeof(uint64_t);
      |                                     ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2142:37: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'size_t tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::calcNumBytesTotal(size_t) const':
/build/tracy/cmake/../server/tracy_robin_hood.h:2157:37: error: 'uint64_t' does not name a type [-Wtemplate-body]
 2157 |         auto const ne = static_cast<uint64_t>(numElements);
      |                                     ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2157:37: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:2158:36: error: 'uint64_t' does not name a type [-Wtemplate-body]
 2158 |         auto const s = static_cast<uint64_t>(sizeof(Node));
      |                                    ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2158:36: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:2159:40: error: 'uint64_t' does not name a type [-Wtemplate-body]
 2159 |         auto const infos = static_cast<uint64_t>(calcNumBytesInfo(numElements));
      |                                        ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2159:40: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:2164:45: error: 'uint64_t' does not name a type [-Wtemplate-body]
 2164 |         if (ROBIN_HOOD_UNLIKELY(static_cast<uint64_t>(total) != total64)) {
      |                                             ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:182:61: note: in definition of macro 'ROBIN_HOOD_UNLIKELY'
  182 | #    define ROBIN_HOOD_UNLIKELY(condition) __builtin_expect(condition, 0)
      |                                                             ^~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2164:45: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:182:61: note: in definition of macro 'ROBIN_HOOD_UNLIKELY'
  182 | #    define ROBIN_HOOD_UNLIKELY(condition) __builtin_expect(condition, 0)
      |                                                             ^~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'void tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::rehashPowerOfTwo(size_t, bool)':
/build/tracy/cmake/../server/tracy_robin_hood.h:2214:9: error: 'uint8_t' was not declared in this scope [-Wtemplate-body]
 2214 |         uint8_t const* const oldInfo = mInfo;
      |         ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2214:9: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:2222:21: error: 'oldInfo' was not declared in this scope [-Wtemplate-body]
 2222 |                 if (oldInfo[i] != 0) {
      |                     ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'std::pair<tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<false>, bool> tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::try_emplace_impl(OtherKey&&, Args&& ...)':
/build/tracy/cmake/../server/tracy_robin_hood.h:2278:70: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2278 |         return std::make_pair(iterator(mKeyVals + idxAndState.first, mInfo + idxAndState.first),
      |                                                                      ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'std::pair<tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<false>, bool> tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::insertOrAssignImpl(OtherKey&&, Mapped&&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:2308:70: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2308 |         return std::make_pair(iterator(mKeyVals + idxAndState.first, mInfo + idxAndState.first),
      |                                                                      ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'void tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::initData(size_t)':
/build/tracy/cmake/../server/tracy_robin_hood.h:2325:9: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2325 |         mInfo = reinterpret_cast<uint8_t*>(mKeyVals + numElementsWithBuffer);
      |         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2325:34: error: 'uint8_t' does not name a type [-Wtemplate-body]
 2325 |         mInfo = reinterpret_cast<uint8_t*>(mKeyVals + numElementsWithBuffer);
      |                                  ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2325:34: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:2325:41: error: expected '>' before '*' token [-Wtemplate-body]
 2325 |         mInfo = reinterpret_cast<uint8_t*>(mKeyVals + numElementsWithBuffer);
      |                                         ^
/build/tracy/cmake/../server/tracy_robin_hood.h:2331:9: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 2331 |         mInfoInc = InitialInfoInc;
      |         ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2331:20: error: 'InitialInfoInc' was not declared in this scope [-Wtemplate-body]
 2331 |         mInfoInc = InitialInfoInc;
      |                    ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2332:9: error: 'mInfoHashShift' was not declared in this scope [-Wtemplate-body]
 2332 |         mInfoHashShift = InitialInfoHashShift;
      |         ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2332:26: error: 'InitialInfoHashShift' was not declared in this scope [-Wtemplate-body]
 2332 |         mInfoHashShift = InitialInfoHashShift;
      |                          ^~~~~~~~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'std::pair<long unsigned int, tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::InsertionState> tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::insertKeyPrepareEmptySpot(OtherKey&&)':
/build/tracy/cmake/../server/tracy_robin_hood.h:2344:13: error: 'InfoType' was not declared in this scope [-Wtemplate-body]
 2344 |             InfoType info{};
      |             ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2345:34: error: 'info' was not declared in this scope [-Wtemplate-body]
 2345 |             keyToIdx(key, &idx, &info);
      |                                  ^~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2349:28: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2349 |             while (info == mInfo[idx]) {
      |                            ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2369:54: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 2369 |             if (ROBIN_HOOD_UNLIKELY(insertion_info + mInfoInc > 0xFF)) {
      |                                                      ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:182:61: note: in definition of macro 'ROBIN_HOOD_UNLIKELY'
  182 | #    define ROBIN_HOOD_UNLIKELY(condition) __builtin_expect(condition, 0)
      |                                                             ^~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2374:25: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2374 |             while (0 != mInfo[idx]) {
      |                         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2382:13: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2382 |             mInfo[insertion_idx] = static_cast<uint8_t>(insertion_info);
      |             ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2382:48: error: 'uint8_t' does not name a type [-Wtemplate-body]
 2382 |             mInfo[insertion_idx] = static_cast<uint8_t>(insertion_info);
      |                                                ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2382:48: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'bool tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::try_increase_info()':
/build/tracy/cmake/../server/tracy_robin_hood.h:2397:13: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 2397 |         if (mInfoInc <= 2) {
      |             ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2402:9: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 2402 |         mInfoInc = static_cast<uint8_t>(mInfoInc >> 1U);
      |         ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2402:32: error: 'uint8_t' does not name a type [-Wtemplate-body]
 2402 |         mInfoInc = static_cast<uint8_t>(mInfoInc >> 1U);
      |                                ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2402:32: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:2406:11: error: 'mInfoHashShift' was not declared in this scope [-Wtemplate-body]
 2406 |         ++mInfoHashShift;
      |           ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2410:39: error: 'uint64_t' was not declared in this scope [-Wtemplate-body]
 2410 |             auto val = unaligned_load<uint64_t>(mInfo + i);
      |                                       ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2410:39: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:2410:49: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2410 |             auto val = unaligned_load<uint64_t>(mInfo + i);
      |                                                 ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2411:33: error: there are no arguments to 'UINT64_C' that depend on a template parameter, so a declaration of 'UINT64_C' must be available [-Wtemplate-body]
 2411 |             val = (val >> 1U) & UINT64_C(0x7f7f7f7f7f7f7f7f);
      |                                 ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2411:33: note: (if you use '-fpermissive', G++ will accept your code, but allowing the use of an undeclared name is deprecated)
/build/tracy/cmake/../server/tracy_robin_hood.h:2415:9: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2415 |         mInfo[numElementsWithBuffer] = 1;
      |         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'void tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::nextHashMultiplier()':
/build/tracy/cmake/../server/tracy_robin_hood.h:2455:9: error: 'mHashMultiplier' was not declared in this scope; did you mean 'nextHashMultiplier'? [-Wtemplate-body]
 2455 |         mHashMultiplier += UINT64_C(0xc4ceb9fe1a85ec54);
      |         ^~~~~~~~~~~~~~~
      |         nextHashMultiplier
/build/tracy/cmake/../server/tracy_robin_hood.h:2455:28: error: there are no arguments to 'UINT64_C' that depend on a template parameter, so a declaration of 'UINT64_C' must be available [-Wtemplate-body]
 2455 |         mHashMultiplier += UINT64_C(0xc4ceb9fe1a85ec54);
      |                            ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In member function 'void tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::init()':
/build/tracy/cmake/../server/tracy_robin_hood.h:2479:9: error: 'mInfo' was not declared in this scope [-Wtemplate-body]
 2479 |         mInfo = reinterpret_cast<uint8_t*>(&mMask);
      |         ^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2479:34: error: 'uint8_t' does not name a type [-Wtemplate-body]
 2479 |         mInfo = reinterpret_cast<uint8_t*>(&mMask);
      |                                  ^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2479:34: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/tracy/cmake/../server/tracy_robin_hood.h:2479:41: error: expected '>' before '*' token [-Wtemplate-body]
 2479 |         mInfo = reinterpret_cast<uint8_t*>(&mMask);
      |                                         ^
/build/tracy/cmake/../server/tracy_robin_hood.h:2483:9: error: 'mInfoInc' was not declared in this scope [-Wtemplate-body]
 2483 |         mInfoInc = InitialInfoInc;
      |         ^~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2483:20: error: 'InitialInfoInc' was not declared in this scope [-Wtemplate-body]
 2483 |         mInfoInc = InitialInfoInc;
      |                    ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2484:9: error: 'mInfoHashShift' was not declared in this scope [-Wtemplate-body]
 2484 |         mInfoHashShift = InitialInfoHashShift;
      |         ^~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2484:26: error: 'InitialInfoHashShift' was not declared in this scope [-Wtemplate-body]
 2484 |         mInfoHashShift = InitialInfoHashShift;
      |                          ^~~~~~~~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h: In instantiation of 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::const_iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::find(const key_type&) const [with bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator; const_iterator = tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>; key_type = const char*]':
/build/tracy/profiler/src/profiler/TracySourceTokenizer.cpp:292:32:   required from here
  292 |             if( s_keywords.find( buf ) != s_keywords.end() ) return TokenColor::Keyword;
      |                 ~~~~~~~~~~~~~~~^~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1946:58: error: no matching function for call to 'tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>::Iter(<brace-enclosed initializer list>)'
 1946 |         return const_iterator{mKeyVals + idx, mInfo + idx};
      |                                                          ^
  • there are 6 candidates
    • candidate 1: 'template<bool OtherIsConst, class> tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<IsConst>::Iter(const tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<OtherIsConst>&) [with bool OtherIsConst = OtherIsConst; bool IsConst = true; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator]'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1241:9:
       1241 |         Iter(Iter<OtherIsConst> const& other) noexcept
            |         ^~~~
      • candidate expects 1 argument, 2 provided
    • candidate 2: 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<IsConst>::Iter(NodePtr, const int*, tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::fast_forward_tag) [with bool IsConst = true; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator; NodePtr = const tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::DataNode<tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>, true>*]'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1249:9:
       1249 |         Iter(NodePtr valPtr, uint8_t const* infoPtr,
            |         ^~~~
      • candidate expects 3 arguments, 2 provided
    • candidate 3: 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<IsConst>::Iter(NodePtr, const int*) [with bool IsConst = true; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator; NodePtr = const tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::DataNode<tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>, true>*]'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1245:9:
       1245 |         Iter(NodePtr valPtr, uint8_t const* infoPtr) noexcept
            |         ^~~~
      • conversion of argument 2 would be ill-formed:
    • candidate 4: 'constexpr tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<IsConst>::Iter() [with bool IsConst = true; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator]'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1232:9:
       1232 |         Iter() = default;
            |         ^~~~
      • candidate expects 0 arguments, 2 provided
    • candidate 5: 'constexpr tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>::Iter(const tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>&)'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1219:11:
       1219 |     class Iter {
            |           ^~~~
      • candidate expects 1 argument, 2 provided
    • candidate 6: 'constexpr tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>::Iter(tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>&&)'
      • candidate expects 1 argument, 2 provided
/build/tracy/cmake/../server/tracy_robin_hood.h: In instantiation of 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::const_iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::cend() const [with bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator; const_iterator = tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>]':
/build/tracy/cmake/../server/tracy_robin_hood.h:2012:16:   required from 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::const_iterator tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::end() const [with bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator; const_iterator = tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>]'
 2012 |         return cend();
      |                ^~~~
/build/tracy/profiler/src/profiler/TracySourceTokenizer.cpp:292:57:   required from here
  292 |             if( s_keywords.find( buf ) != s_keywords.end() ) return TokenColor::Keyword;
      |                                           ~~~~~~~~~~~~~~^~
/build/tracy/cmake/../server/tracy_robin_hood.h:2016:92: error: no matching function for call to 'tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>::Iter(<brace-enclosed initializer list>)'
 2016 |         return const_iterator{reinterpret_cast_no_cast_align_warning<Node*>(mInfo), nullptr};
      |                                                                                            ^
  • there are 6 candidates
    • candidate 1: 'template<bool OtherIsConst, class> tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<IsConst>::Iter(const tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<OtherIsConst>&) [with bool OtherIsConst = OtherIsConst; bool IsConst = true; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator]'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1241:9:
       1241 |         Iter(Iter<OtherIsConst> const& other) noexcept
            |         ^~~~
      • candidate expects 1 argument, 2 provided
    • candidate 2: 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<IsConst>::Iter(NodePtr, const int*, tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::fast_forward_tag) [with bool IsConst = true; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator; NodePtr = const tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::DataNode<tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>, true>*]'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1249:9:
       1249 |         Iter(NodePtr valPtr, uint8_t const* infoPtr,
            |         ^~~~
      • candidate expects 3 arguments, 2 provided
    • candidate 3: 'tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<IsConst>::Iter(NodePtr, const int*) [with bool IsConst = true; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator; NodePtr = const tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::DataNode<tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>, true>*]'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1245:9:
       1245 |         Iter(NodePtr valPtr, uint8_t const* infoPtr) noexcept
            |         ^~~~
      • conversion of argument 1 would be ill-formed:
    • candidate 4: 'constexpr tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<IsConst>::Iter() [with bool IsConst = true; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator]'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1232:9:
       1232 |         Iter() = default;
            |         ^~~~
      • candidate expects 0 arguments, 2 provided
    • candidate 5: 'constexpr tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>::Iter(const tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>&)'
      /build/tracy/cmake/../server/tracy_robin_hood.h:1219:11:
       1219 |     class Iter {
            |           ^~~~
      • candidate expects 1 argument, 2 provided
    • candidate 6: 'constexpr tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>::Iter(tracy::detail::Table<true, 80, const char*, void, tracy::charutil::Hasher, tracy::charutil::Comparator>::Iter<true>&&)'
      • candidate expects 1 argument, 2 provided
/build/tracy/cmake/../server/tracy_robin_hood.h: In instantiation of 'bool tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::try_increase_info() [with bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator]':
/build/tracy/cmake/../server/tracy_robin_hood.h:2430:53:   required from 'bool tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::increase_size() [with bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator]'
 2430 |         if (mNumElements < maxNumElementsAllowed && try_increase_info()) {
      |                                                     ^~~~~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2360:22:   required from 'std::pair<long unsigned int, tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::InsertionState> tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::insertKeyPrepareEmptySpot(OtherKey&&) [with OtherKey = const char* const&; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator]'
 2360 |                 if (!increase_size()) {
      |                      ^~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1793:53:   required from 'std::pair<tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<false>, bool> tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::emplace(Args&& ...) [with Args = {const char* const&}; bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator]'
 1793 |         auto idxAndState = insertKeyPrepareEmptySpot(getFirstConst(n));
      |                            ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:1869:23:   required from 'std::pair<tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::Iter<false>, bool> tracy::detail::Table<IsFlat, MaxLoadFactor100, Key, T, Hash, KeyEqual>::insert(const value_type&) [with bool IsFlat = true; long unsigned int MaxLoadFactor100 = 80; Key = const char*; T = void; Hash = tracy::charutil::Hasher; KeyEqual = tracy::charutil::Comparator; value_type = const char*]'
 1869 |         return emplace(keyval);
      |                ~~~~~~~^~~~~~~~
/build/tracy/profiler/src/profiler/TracySourceTokenizer.cpp:24:19:   required from here
   24 |         ret.insert( v );
      |         ~~~~~~~~~~^~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2411:41: error: 'UINT64_C' was not declared in this scope
 2411 |             val = (val >> 1U) & UINT64_C(0x7f7f7f7f7f7f7f7f);
      |                                 ~~~~~~~~^~~~~~~~~~~~~~~~~~~~
/build/tracy/cmake/../server/tracy_robin_hood.h:2411:41: note: 'UINT64_C' is a function-like macro and might be used incorrectly
```
### Additional context

There is also an update request here: https://github.com/NixOS/nixpkgs/issues/556389

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20260929.b4fd65b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/b54nhac0czv6fq1wr72gna7vkjxfnbk9-source`

### Notify maintainers

@mpickering @nagisa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568965
