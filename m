From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: 1.22.1 -> 1.23.1, update fetcherVersion
Date: Wed, 19 Nov 2025 03:31:26 +0000
Message-ID: <463074.c3550549185@nixpkgs.nixlore.dev>
In-Reply-To: <463074@nixpkgs.nixlore.dev>
References: <463074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463074#issuecomment-3550549185
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I can confirm the version = 2 fixes the issue, and the hash is correct.

---

But this bump seems to break Darwin. I get this error when starting the app:
```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------
Process:             .Podman Desktop-wrapped [39613]
Path:                /Volumes/VOLUME/*/Podman Desktop.app/Contents/MacOS/.Podman Desktop-wrapped
Identifier:          .Podman Desktop-wrapped
Version:             ???
Code Type:           ARM-64 (Native)
Role:                Foreground
Parent Process:      launchd [1]
Coalition:           io.podmandesktop.PodmanDesktop [37499]
User ID:             501

Date/Time:           2025-11-18 22:29:08.8288 -0500
Launch Time:         2025-11-18 22:29:08.2039 -0500
Hardware Model:      Mac16,10
OS Version:          macOS 26.0.1 (25A362)
Release Type:        User

Crash Reporter Key:  1F83FC7E-79D0-6E3E-3CC4-BC2DCF710B9E
Incident Identifier: 019DBE15-BF0F-4848-84B2-9909156C00BF

Time Awake Since Boot: 960000 seconds

System Integrity Protection: enabled

Triggered by Thread: 0

Exception Type:    EXC_BREAKPOINT (SIGTRAP)
Exception Codes:   0x0000000000000001, 0x0000000111548140

Termination Reason:  Namespace SIGNAL, Code 5, Trace/BPT trap: 5
Terminating Process: exc handler [39613]


Thread 0 Crashed:
0   Electron Framework            	       0x111548140 v8::V8::EnableWebAssemblyTrapHandler(bool) + 100
1   Electron Framework            	       0x11244b50c v8::CpuProfileNode::GetNodeId() const + 162012
2   Electron Framework            	       0x111ccd4f4 rust_png$cxxbridge1$Reader$try_get_chrm + 187688
3   Electron Framework            	       0x113ca068c _v8_internal_Node_Print(void*) + 5989516
4   Electron Framework            	       0x1119fbe24 node::PrincipalRealm::wasm_streaming_object_constructor() const + 54672
5   Electron Framework            	       0x1119fbd4c node::PrincipalRealm::wasm_streaming_object_constructor() const + 54456
6   Electron Framework            	       0x11160e690 node::inspector::protocol::Value::AppendSerialized(std::__Cr::vector<unsigned char, std::__Cr::allocator<unsigned char>>*) const + 71688
7   Electron Framework            	       0x11160b014 node::inspector::protocol::Value::AppendSerialized(std::__Cr::vector<unsigned char, std::__Cr::allocator<unsigned char>>*) const + 57740
8   Electron Framework            	       0x1118963bc v8::Message::GetScriptOrigin() const + 22332
9   Electron Framework            	       0x111895d7c v8::Message::GetScriptOrigin() const + 20732
10  Electron Framework            	       0x11235caec ElectronMain + 124
11  dyld                          	       0x181fadd54 start + 7184
```
I will check if Linux is also broken in a few minutes and update.
