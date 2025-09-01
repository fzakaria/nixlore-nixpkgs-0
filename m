From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: monado: segfault on startup
Date: Mon, 01 Sep 2025 06:03:01 +0000
Message-ID: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Monado segfaults on startup since 688b2a5f1b38c9bc448dc99377a55230f509fda7. Replacing the `protobuf` build input in opencv4 with `protobuf_21` fixes the issue.

### Steps to reproduce

1. Start `monado-service` or `monado-ctl`
2. It crashes

### Expected behaviour

Should open fine

### Screenshots

_No response_

### Relevant log output

```console
PID: 158627 (monado-service)
           UID: 1000 (sapphire)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2025-09-01 01:00:56 CDT (17s ago)
  Command Line: monado-service
    Executable: /nix/store/kkkbp07byffb3zkp8rhniy5yly1jijmh-monado-25.0.0/bin/monado-service
[snip]
  Size on Disk: 1.4M
       Message: Process 158627 (monado-service) of user 1000 dumped core.
                
[snip]
                Stack trace of thread 158627:
                #0  0x00007f087fcc24a8 _ZN6google8protobuf8internal20RepeatedPtrFieldBase13ClearNonEmptyINS1_18GenericTypeHandlerINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEEEvv (libprotobuf.so.31.1.0 + 0xc24a8)
                #1  0x00007f087fd52a9c _ZN6google8protobuf19FileDescriptorProto5ClearEv (libprotobuf.so.31.1.0 + 0x152a9c)
                #2  0x00007f0886d1bab7 _ZNK6google8protobuf11MessageLite29LogInitializationErrorMessageEv (libprotobuf-lite.so.32 + 0x61ab7)
                #3  0x00007f0886d1cc29 _ZN6google8protobuf11MessageLite14ParseFromArrayEPKvi (libprotobuf-lite.so.32 + 0x62c29)
                #4  0x00007f087fd5dcc4 _ZN6google8protobuf25EncodedDescriptorDatabase3AddEPKvi (libprotobuf.so.31.1.0 + 0x15dcc4)
                #5  0x00007f087fd14007 _ZN6google8protobuf14DescriptorPool24InternalAddGeneratedFileEPKvi (libprotobuf.so.31.1.0 + 0x114007)
                #6  0x00007f087fd9451b _ZN6google8protobuf8internal14AddDescriptorsEPKNS1_15DescriptorTableE (libprotobuf.so.31.1.0 + 0x19451b)
                #7  0x00007f087fd94503 _ZN6google8protobuf8internal14AddDescriptorsEPKNS1_15DescriptorTableE (libprotobuf.so.31.1.0 + 0x194503)
                #8  0x00007f088b55f72f call_init (ld-linux-x86-64.so.2 + 0x472f)
                #9  0x00007f088b55f82d _dl_init (ld-linux-x86-64.so.2 + 0x482d)
                #10 0x00007f088b578be0 _dl_start_user (ld-linux-x86-64.so.2 + 0x1dbe0)
                ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.11 (Xantusia), 25.11.20250825.3b9f00d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source`

### Notify maintainers

@Scrumplex 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439075
