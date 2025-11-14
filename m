From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pyarrow on darwin - possible python bug malloc error
Date: Fri, 14 Nov 2025 00:47:33 +0000
Message-ID: <461396.c3530341980@nixpkgs.nixlore.dev>
In-Reply-To: <461396@nixpkgs.nixlore.dev>
References: <461396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461396#issuecomment-3530341980
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From other discussions, `protobuf` is the likely culprit. There are three different versions in the pyarrow closure.

> looking at the pyarrow package there is three protobuf versions in its transitive closure
> 30 via apache-orc (via arrow-cpp)
> 31 via arrow-cpp (pinned in arrow-cpp)
> 33 via grpc (via arrow-cpp)

Here's the stack trace:
```sh
Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   libsystem_kernel.dylib        	       0x18425f5b0 __pthread_kill + 8
1   libsystem_pthread.dylib       	       0x184299888 pthread_kill + 296
2   libsystem_c.dylib             	       0x18419e850 abort + 124
3   libsystem_malloc.dylib        	       0x18409d224 malloc_vreport + 892
4   libsystem_malloc.dylib        	       0x1840a0f78 malloc_report + 64
5   libsystem_malloc.dylib        	       0x1840a5e04 ___BUG_IN_CLIENT_OF_LIBMALLOC_POINTER_BEING_FREED_WAS_NOT_ALLOCATED + 76
6   libprotobuf.33.0.0.dylib      	       0x114c6d610 google::protobuf::FileOptions::SharedDtor(google::protobuf::MessageLite&) + 152
7   libprotobuf.33.0.0.dylib      	       0x114c61828 google::protobuf::FileDescriptorProto::SharedDtor(google::protobuf::MessageLite&) + 68
8   libprotobuf.33.0.0.dylib      	       0x114c618a8 google::protobuf::FileDescriptorProto::~FileDescriptorProto() + 20
9   libprotobuf.33.0.0.dylib      	       0x114c7f190 google::protobuf::EncodedDescriptorDatabase::Add(void const*, int) + 112
10  libprotobuf.33.0.0.dylib      	       0x114c11090 google::protobuf::DescriptorPool::InternalAddGeneratedFile(void const*, int) + 104
11  libprotobuf.33.0.0.dylib      	       0x114cd26a4 google::protobuf::internal::AddDescriptors(google::protobuf::internal::DescriptorTable const*) + 148
12  dyld                          	       0x183eeecb0 invocation function for block in dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 444
13  dyld                          	       0x183f2c730 invocation function for block in dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 324
14  dyld                          	       0x183f4b534 invocation function for block in mach_o::Header::forEachSection(void (mach_o::Header::SectionInfo const&, bool&) block_pointer) const + 312
15  dyld                          	       0x183f48158 mach_o::Header::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const + 208
16  dyld                          	       0x183f499f0 mach_o::Header::forEachSection(void (mach_o::Header::SectionInfo const&, bool&) block_pointer) const + 124
17  dyld                          	       0x183f2c220 dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 516
18  dyld                          	       0x183eeea68 dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 172
19  dyld                          	       0x183ef68b0 dyld4::JustInTimeLoader::runInitializers(dyld4::RuntimeState&) const + 36
20  dyld                          	       0x183eef214 dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, dyld3::Array<dyld4::Loader const*>&, dyld3::Array<dyld4::Loader const*>&) const + 308
21  dyld                          	       0x183eef1b4 dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, dyld3::Array<dyld4::Loader const*>&, dyld3::Array<dyld4::Loader const*>&) const + 212
22  dyld                          	       0x183eef1b4 dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, dyld3::Array<dyld4::Loader const*>&, dyld3::Array<dyld4::Loader const*>&) const + 212
23  dyld                          	       0x183eef1b4 dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, dyld3::Array<dyld4::Loader const*>&, dyld3::Array<dyld4::Loader const*>&) const + 212
24  dyld                          	       0x183eef1b4 dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, dyld3::Array<dyld4::Loader const*>&, dyld3::Array<dyld4::Loader const*>&) const + 212
25  dyld                          	       0x183ef3e50 dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const::$_0::operator()() const + 180
26  dyld                          	       0x183eef530 dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const + 716
27  dyld                          	       0x183f13ad0 dyld4::APIs::dlopen_from(char const*, int, void*)::$_0::operator()() const + 1856
28  dyld                          	       0x183f0836c dyld4::APIs::dlopen_from(char const*, int, void*) + 1104
29  dyld                          	       0x183f07e70 dyld4::APIs::dlopen(char const*, int) + 128
30  libpython3.13.dylib           	       0x10340d2f0 _PyImport_FindSharedFuncptr + 324
31  libpython3.13.dylib           	       0x1033a0af4 _PyImport_GetModInitFunc + 56
32  libpython3.13.dylib           	       0x10339f46c _imp_create_dynamic + 500
33  libpython3.13.dylib           	       0x103206d54 cfunction_vectorcall_FASTCALL + 280
34  libpython3.13.dylib           	       0x103336eb0 _PyEval_EvalFrameDefault + 13948
35  libpython3.13.dylib           	       0x103183dc4 object_vacall + 428
36  libpython3.13.dylib           	       0x103183ac4 PyObject_CallMethodObjArgs + 124
37  libpython3.13.dylib           	       0x10339a164 PyImport_ImportModuleLevelObject + 3048
38  libpython3.13.dylib           	       0x10333c2c8 _PyEval_EvalFrameDefault + 35476
39  libpython3.13.dylib           	       0x103333328 PyEval_EvalCode + 308
40  libpython3.13.dylib           	       0x10332dd48 builtin_exec + 1888
41  libpython3.13.dylib           	       0x103206e68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
42  libpython3.13.dylib           	       0x103336eb0 _PyEval_EvalFrameDefault + 13948
43  libpython3.13.dylib           	       0x103329288 map_next + 260
44  libpython3.13.dylib           	       0x1031cb614 list_extend_iter_lock_held + 316
45  libpython3.13.dylib           	       0x1031c9d78 list_vectorcall + 488
46  libpython3.13.dylib           	       0x103181c98 PyObject_Vectorcall + 92
47  libpython3.13.dylib           	       0x103335f18 _PyEval_EvalFrameDefault + 9956
48  libpython3.13.dylib           	       0x103333328 PyEval_EvalCode + 308
49  libpython3.13.dylib           	       0x1033d9df4 run_eval_code_obj + 268
50  libpython3.13.dylib           	       0x1033d96cc run_mod + 384
51  libpython3.13.dylib           	       0x1033d5bbc _PyRun_SimpleStringFlagsWithName + 544
52  libpython3.13.dylib           	       0x10340de9c Py_RunMain + 2184
53  libpython3.13.dylib           	       0x10340e590 pymain_main + 756
54  libpython3.13.dylib           	       0x10340e69c Py_BytesMain + 60
55  dyld                          	       0x183ed1d54 start + 7184
```
