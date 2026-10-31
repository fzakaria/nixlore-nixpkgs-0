From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: patchelf failures caused by 0.19.2
Date: Sat, 31 Oct 2026 08:50:02 +0000
Message-ID: <577387.c6541348097@nixpkgs.nixlore.dev>
In-Reply-To: <577387@nixpkgs.nixlore.dev>
References: <577387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6541348097
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've released [0.19.3](https://github.com/NixOS/patchelf/releases/tag/0.19.3) that addresses most of these issues:

| Case | Version / architecture | 0.19.3 result | Verification / limits |
|---|---|---|---|
| GNAT bootstrap | 16.1.0-1 | Fixed | Executable rewrite and loader checks pass |
| CUDA libcufile / gdsio | 1.19.1.55 | Fixed | Repatching regression checks pass |
| CUDA nvcc / cicc | 12.9.86 | Fixed | Repatching regression checks pass; no full CUDA workload |
| NVIDIA utilities / nvidia-smi | 615.78.08 | Fixed | Patching and startup checks pass; no GPU workload |
| NVIDIA nvidia-powerd | 615.78.08 | Environment limited | Filesystem exception creating `/var/log/nvtopps`; controls fail identically |
| Radeon GPU Profiler | 2.7.1 | Fixed | Patching and loader checks pass |
| .NET apphost | 2.1.30 | Pass | Shared failure case underlying qbittorrent-cli/naps2 reports; full packages not rebuilt |
| Grpc.Tools | 2.83.0, x86_64 + AArch64 | Fixed | Exact interpreter/add-needed/add-rpath sequence passes; clean `readelf` after every operation |
| Android CMake / Ninja | 3.22.1 / 1.10.2 | Fixed | Reported patching/startup reproductions pass |
| ARM GNU toolchain | 15.3.rel1 / compiler 15.3.1 | Fixed | Checked executable rewrite/startup failures pass; no complete compiler bootstrap |
| Official Node.js | 24.22.1, x86_64 + AArch64 | Pass | Patched binaries execute and print expected versions |
| Cursor bundled Node.js | 24.5.0, x86_64 + AArch64 | Pass | Patched binaries execute and print expected versions |
| Cursor static objects | Four ELF inputs | Expected rejection | Static objects reject interpreter changes |
| Insync executable | 3.9.11.60043 | Fixed | `--help` passes after all eight RPATH lengths, 50–6400 bytes; 0.19.2 crashed in seven |
| Insync QtWebEngineProcess.debug | Debug-only ELF | Still fails | `data offset extends past file end`; retain package workaround to skip/remove this object |
| OpenCode | 2.0.32, x86_64 + AArch64 | Fixed | Exact official npm binaries, integrity verified; initial and repeated rewrites execute successfully; 0.19.2 and initial release candidate segfaulted |
| REAPER | 7.82, x86_64 | Pass | Main/plugin-host loader checks pass; full interface starts and registers JACK input/output ports |
| Pianoteq Trial | 9.2.1, x86_64 | Fixed | Startup passes; JACK MIDI input produces captured nonzero audio |
| Pianoteq Trial | 9.2.1, AArch64 | Pass | Executes with dependency closure; controls also pass this ARM sequence |
| Renoise Demo | 3.5.4, x86_64 | Pass | Main/plugin-server loader checks pass; full interface starts and registers JACK stereo output ports |
| Audacity | 4.0.0, x86_64 | Pass | Repatched native executable records through JACK; PortAudio stream checks also pass |
| Bitwig helper | 6.1.4 | Fixed | Previously reproduced helper regression remains fixed |
| Bitwig main / JACK | 6.1.4 | Limited coverage | Main application reaches EULA screen; JACK behavior remains unverified because EULA was not accepted |
