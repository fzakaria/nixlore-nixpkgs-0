From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-orc: 2.1.2 -> 2.2.1
Date: Mon, 17 Nov 2025 09:42:18 +0000
Message-ID: <461975.c3540826965@nixpkgs.nixlore.dev>
In-Reply-To: <461975@nixpkgs.nixlore.dev>
References: <461975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461975#issuecomment-3540826965
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would break `arrow-cpp` build if merged by itself right now.
```
[734/866] Linking CXX executable release/arrow-buffer-test
FAILED: [code=1] release/arrow-buffer-test 
: && /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ -Wno-noexcept-type -Wno-self-move  -fdiagnostics-color=always  -Wall -fno-semantic-interposition -msse4.2  -O3 -DNDEBUG -O2 -ftree-vectorize -Wl,--
dependency-file=src/arrow/CMakeFiles/arrow-buffer-test.dir/link.d src/arrow/CMakeFiles/arrow-buffer-test.dir/buffer_test.cc.o -o release/arrow-buffer-test  -Wl,-rpath,/build/source/cpp/build/release  release/libarrow_testin
g.so.2000.0.0  /nix/store/xb65lffrn4fkg2ks6l0nwsnx6qhl9z0k-gtest-1.17.0/lib/libgmock.so.1.17.0  /nix/store/xb65lffrn4fkg2ks6l0nwsnx6qhl9z0k-gtest-1.17.0/lib/libgtest_main.so.1.17.0  release/libarrow.so.2000.0.0  /nix/store/
xb65lffrn4fkg2ks6l0nwsnx6qhl9z0k-gtest-1.17.0/lib/libgtest.so.1.17.0 && :
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: release/libarrow.so.2000.0.0: undefined reference to `google::protobuf::internal::RepeatedPtrFieldBase::MergeFromConcreteMessage(google::protobuf::internal::
RepeatedPtrFieldBase const&, google::protobuf::Arena*, void* (*)(google::protobuf::Arena*, void const*))'
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: release/libarrow.so.2000.0.0: undefined reference to `google::protobuf::internal::RepeatedPtrFieldBase::InternalExtend(int, google::protobuf::Arena*)'
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: release/libarrow.so.2000.0.0: undefined reference to `void google::protobuf::internal::RepeatedPtrFieldBase::MergeFrom<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(google::protobuf::internal::RepeatedPtrFieldBase const&, google::protobuf::Arena*)'
collect2: error: ld returned 1 exit status
[735/866] Linking CXX executable release/arrow-array-test
FAILED: [code=1] release/arrow-array-test 
: && /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ -Wno-noexcept-type -Wno-self-move  -fdiagnostics-color=always  -Wall -fno-semantic-interposition -msse4.2  -O3 -DNDEBUG -O2 -ftree-vectorize -Wl,--dependency-file=src/arrow/CMakeFiles/arrow-array-test.dir/link.d src/arrow/CMakeFiles/arrow-array-test.dir/array/array_test.cc.o src/arrow/CMakeFiles/arrow-array-test.dir/array/array_binary_test.cc.o src/arrow/CMakeFiles/arrow-array-test.dir/array/array_dict_test.cc.o src/arrow/CMakeFiles/arrow-array-test.dir/array/array_list_test.cc.o src/arrow/CMakeFiles/arrow-array-test.dir/array/array_list_view_test.cc.o src/arrow/CMakeFiles/arrow-array-test.dir/array/array_run_end_test.cc.o src/arrow/CMakeFiles/arrow-array-test.dir/array/array_struct_test.cc.o src/arrow/CMakeFiles/arrow-array-test.dir/array/array_union_test.cc.o src/arrow/CMakeFiles/arrow-array-test.dir/array/array_view_test.cc.o src/arrow/CMakeFiles/arrow-array-test.dir/array/statistics_test.cc.o -o release/arrow-array-test  -Wl,-rpath,/build/source/cpp/build/release  release/libarrow_testing.so.2000.0.0  /nix/store/xb65lffrn4fkg2ks6l0nwsnx6qhl9z0k-gtest-1.17.0/lib/libgmock.so.1.17.0  /nix/store/xb65lffrn4fkg2ks6l0nwsnx6qhl9z0k-gtest-1.17.0/lib/libgtest_main.so.1.17.0  release/libarrow.so.2000.0.0  /nix/store/xb65lffrn4fkg2ks6l0nwsnx6qhl9z0k-gtest-1.17.0/lib/libgtest.so.1.17.0 && :
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: release/libarrow.so.2000.0.0: undefined reference to `google::protobuf::internal::RepeatedPtrFieldBase::MergeFromConcreteMessage(google::protobuf::internal::RepeatedPtrFieldBase const&, google::protobuf::Arena*, void* (*)(google::protobuf::Arena*, void const*))'
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: release/libarrow.so.2000.0.0: undefined reference to `google::protobuf::internal::RepeatedPtrFieldBase::InternalExtend(int, google::protobuf::Arena*)'
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: release/libarrow.so.2000.0.0: undefined reference to `void google::protobuf::internal::RepeatedPtrFieldBase::MergeFrom<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(google::protobuf::internal::RepeatedPtrFieldBase const&, google::protobuf::Arena*)'
collect2: error: ld returned 1 exit status
[736/866] Linking CXX executable release/arrow-extension-type-test
FAILED: [code=1] release/arrow-extension-type-test 
: && /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ -Wno-noexcept-type -Wno-self-move  -fdiagnostics-color=always  -Wall -fno-semantic-interposition -msse4.2  -O3 -DNDEBUG -O2 -ftree-vectorize -Wl,--dependency-file=src/arrow/CMakeFiles/arrow-extension-type-test.dir/link.d src/arrow/CMakeFiles/arrow-extension-type-test.dir/extension_type_test.cc.o -o release/arrow-extension-type-test  -Wl,-rpath,/build/source/cpp/build/release  release/libarrow_testing.so.2000.0.0  /nix/store/xb65lffrn4fkg2ks6l0nwsnx6qhl9z0k-gtest-1.17.0/lib/libgmock.so.1.17.0  /nix/store/xb65lffrn4fkg2ks6l0nwsnx6qhl9z0k-gtest-1.17.0/lib/libgtest_main.so.1.17.0  release/libarrow.so.2000.0.0  /nix/store/xb65lffrn4fkg2ks6l0nwsnx6qhl9z0k-gtest-1.17.0/lib/libgtest.so.1.17.0 && :
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: release/libarrow.so.2000.0.0: undefined reference to `google::protobuf::internal::RepeatedPtrFieldBase::MergeFromConcreteMessage(google::protobuf::internal::RepeatedPtrFieldBase const&, google::protobuf::Arena*, void* (*)(google::protobuf::Arena*, void const*))'
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: release/libarrow.so.2000.0.0: undefined reference to `google::protobuf::internal::RepeatedPtrFieldBase::InternalExtend(int, google::protobuf::Arena*)'
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: release/libarrow.so.2000.0.0: undefined reference to `void google::protobuf::internal::RepeatedPtrFieldBase::MergeFrom<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(google::protobuf::internal::RepeatedPtrFieldBase const&, google::protobuf::Arena*)'
collect2: error: ld returned 1 exit status
```
