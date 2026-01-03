From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] web-eid-app: 2.6.0 -> 2.8.0
Date: Sat, 03 Jan 2026 13:07:08 +0000
Message-ID: <476311.c3707044351@nixpkgs.nixlore.dev>
In-Reply-To: <476311@nixpkgs.nixlore.dev>
References: <476311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476311#issuecomment-3707044351
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! The version in nixpkgs right now also regressed recently:
```
In file included from /build/source/lib/libelectronic-id/lib/libpcsc-cpp/src/utils.cpp:23:
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:73:11: error: 'uint16_t' does not name a type
   73 | constexpr uint16_t toSW(byte_type sw1, byte_type sw2) noexcept
      |           ^~~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:30:1: note: 'uint16_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   29 | #include <limits>
  +++ |+#include <cstdint>
   30 | 
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:135:15: error: 'uint16_t' does not name a type
  135 |     constexpr uint16_t toSW() const noexcept { return pcsc_cpp::toSW(sw1, sw2); }
      |               ^~~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:135:15: note: 'uint16_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:198:11: error: 'uint8_t' does not name a type
  198 | constexpr uint8_t PIN_PAD_PIN_ENTRY_TIMEOUT = 90; // 1 minute, 30 seconds
      |           ^~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:198:11: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:227:58: error: 'uint16_t' has not been declared
  227 |     ResponseApdu transmitCTL(const CommandApdu& command, uint16_t lang, uint8_t minlen) const;
      |                                                          ^~~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:227:58: note: 'uint16_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:227:73: error: 'uint8_t' has not been declared
  227 |     ResponseApdu transmitCTL(const CommandApdu& command, uint16_t lang, uint8_t minlen) const;
      |                                                                         ^~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:227:73: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
In file included from /build/source/lib/libelectronic-id/lib/libpcsc-cpp/src/Reader.cpp:23:
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:73:11: error: 'uint16_t' does not name a type
   73 | constexpr uint16_t toSW(byte_type sw1, byte_type sw2) noexcept
      |           ^~~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:30:1: note: 'uint16_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   29 | #include <limits>
  +++ |+#include <cstdint>
   30 | 
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:135:15: error: 'uint16_t' does not name a type
  135 |     constexpr uint16_t toSW() const noexcept { return pcsc_cpp::toSW(sw1, sw2); }
      |               ^~~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:135:15: note: 'uint16_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:198:11: error: 'uint8_t' does not name a type
  198 | constexpr uint8_t PIN_PAD_PIN_ENTRY_TIMEOUT = 90; // 1 minute, 30 seconds
      |           ^~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:198:11: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:227:58: error: 'uint16_t' has not been declared
  227 |     ResponseApdu transmitCTL(const CommandApdu& command, uint16_t lang, uint8_t minlen) const;
      |                                                          ^~~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:227:58: note: 'uint16_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:227:73: error: 'uint8_t' has not been declared
  227 |     ResponseApdu transmitCTL(const CommandApdu& command, uint16_t lang, uint8_t minlen) const;
      |                                                                         ^~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:227:73: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
In file included from /build/source/lib/libelectronic-id/lib/libpcsc-cpp/src/listReaders.cpp:23:
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:73:11: error: 'uint16_t' does not name a type
   73 | constexpr uint16_t toSW(byte_type sw1, byte_type sw2) noexcept
      |           ^~~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:30:1: note: 'uint16_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   29 | #include <limits>
  +++ |+#include <cstdint>
   30 | 
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:135:15: error: 'uint16_t' does not name a type
  135 |     constexpr uint16_t toSW() const noexcept { return pcsc_cpp::toSW(sw1, sw2); }
      |               ^~~~~~~~
/build/source/lib/libelectronic-id/lib/libpcsc-cpp/include/pcsc-cpp/pcsc-cpp.hpp:135:15: note: 'uint16_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
make[2]: *** [lib/libelectronic-id/lib/libpcsc-cpp/CMakeFiles/pcsc-cpp.dir/build.make:121: lib/libelectronic-id/lib/libpcsc-cpp/CMakeFiles/pcsc-cpp.dir/src/utils.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```
