From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Fri, 02 Oct 2026 15:43:54 +0000
Message-ID: <569264.c5955937766@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5955937766
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before/while you pour time into that

As said, I had the Python bump planned for a while and my clusters have been on Python 3.14 for a while now.
All the failures right now seem to actually be part of the compiler update, completely unrelated to the Python bump.

---

That said, latest attempt failed to link at 99% ;-;
```text
[ 99%] Linking CXX executable ../../bin/radosgw-admin
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: ../../lib/librgw_common.a(rgw_rest.cc.o): in function `abort_early(req_state*, RGWOp*, int, RGWHandler*, optional_yield)':
rgw_rest.cc:(.text+0xfffe): undefined reference to `RGWSwiftWebsiteHandler::error_handler(int, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, optional_yield)'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: ../../lib/librgw_common.a(rgw_rest.cc.o): in function `RGWHandler_REST_Bucket_SWIFT::error_handler(int, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, optional_yield)':
rgw_rest.cc:(.text._ZN28RGWHandler_REST_Bucket_SWIFT13error_handlerEiPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE14optional_yield[_ZN28RGWHandler_REST_Bucket_SWIFT13error_handlerEiPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE14optional_yield]+0x5): undefined reference to `RGWSwiftWebsiteHandler::error_handler(int, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, optional_yield)'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: ../../lib/librgw_common.a(rgw_rest.cc.o): in function `RGWHandler_REST_Obj_SWIFT::error_handler(int, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, optional_yield)':
rgw_rest.cc:(.text._ZN25RGWHandler_REST_Obj_SWIFT13error_handlerEiPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE14optional_yield[_ZN25RGWHandler_REST_Obj_SWIFT13error_handlerEiPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE14optional_yield]+0x5): undefined reference to `RGWSwiftWebsiteHandler::error_handler(int, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, optional_yield)'
collect2: error: ld returned 1 exit status
```
