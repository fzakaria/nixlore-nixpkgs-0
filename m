From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.11.10 -> 0.12.0
Date: Sat, 20 Sep 2025 17:28:59 +0000
Message-ID: <444711.c3315127160@nixpkgs.nixlore.dev>
In-Reply-To: <444711@nixpkgs.nixlore.dev>
References: <444711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444711#issuecomment-3315127160
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that parts of the build are not fully parallel.

`go test` is invoked with `-p 32` for parallelism, but still seems to do some `g++` invocations that look quite serial:

```
└─ nix-build --no-out-link -A ollama-cuda
  └─ bash -e /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
     └─ bash -e /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
        └─ go test -ldflags=-s -w -X=github.com/ollama/ollama/version.Version=0.12.0 -X=github.com/ollama/ollama/server.mode=release -buildid= -p 32 -vet=off -skip=^TestPushHandler/unauthorized_push$ ./cmd
           └─ /nix/store/6vry7b0a2p61bqcr4vfnbwds0nyfwyp0-gcc-14.3.0/bin/g++ -fPIC -fstack-clash-protection -O2 -U_FORTIFY_SOURCE -Wformat -Wformat-security -Werror=format-security -fzero-call-used-regs=used-gpr -fstack-protector-strong --param ssp-buffer-size=4 -fno-strict-overflow -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -I /build/source/llama/llama.cpp/src -fPIC -m64 -pthread -Wl,--no-gc-sections -fmessage-length=0 -ffile-prefix-map=/build/go-build3051897322/b264=/tmp/go-build -gno-record-gcc-switches -I/build/source/llama/llama.cpp/src/../include -I/build/source/llama/llama.cpp/src/../../../ml/backend/ggml/ggml/include -I /build/go-build3051897322/b264/ -O2 -g -std=c++17 -frandom-seed=VUkESAa0cuNr7_-cTjdV -o /build/go-build3051897322/b264/_x026.o -c llama.cpp -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -B/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/ -idirafter /nix/store/gf3wh0x0rzb1dkx0wx1jvmipydwfzzd5-glibc-2.40-66-dev/include -idirafter /nix/store/6vry7b0a2p61bqcr4vfnbwds0nyfwyp0-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0/include-fixed -B/nix/store/yd0x68897m6pv78k290xpp55nsb66hnv-gcc-14.3.0-lib/lib -frandom-seed=m8ibs4la66 -isystem /nix/store/0m5ly9cqr9fwlpmarfvz2xd222rha2k7-cuda_cudart-12.8.90-dev/include -isystem /nix/store/fiwyjzsvkxmn1dampsryd490y99q2arm-libcublas-12.8.4.1-dev/include -isystem /nix/store/7yr33lzq8grph58sh93c90rplqllciyw-cuda_cccl-12.8.90-dev/include

later:

              /nix/store/6vry7b0a2p61bqcr4vfnbwds0nyfwyp0-gcc-14.3.0/bin/g++ -fPIC -fstack-clash-protection -O2 -U_FORTIFY_SOURCE -Wformat -Wformat-security -Werror=format-security -fzero-call-used-regs=used-gpr -fstack-protector-strong --param ssp-buffer-size=4 -fno-strict-overflow -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -Wl,-dynamic-linker=/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/ld-linux-x86-64.so.2 -m64 -o /build/go-link-771875746/a.out -Wl,--export-dynamic-symbol=main /build/go-link-771875746/trivial.c -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -B/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/ -idirafter /nix/store/gf3wh0x0rzb1dkx0wx1jvmipydwfzzd5-glibc-2.40-66-dev/include -idirafter /nix/store/6vry7b0a2p61bqcr4vfnbwds0nyfwyp0-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0/include-fixed -B/nix/store/yd0x68897m6pv78k290xpp55nsb66hnv-gcc-14.3.0-lib/lib -frandom-seed=m8ibs4la66 -isystem /nix/store/0m5ly9cqr9fwlpmarfvz2xd222rha2k7-cuda_cudart-12.8.90-dev/include -isystem /nix/store/fiwyjzsvkxmn1dampsryd490y99q2arm-libcublas-12.8.4.1-dev/include -isystem /nix/store/7yr33lzq8grph58sh93c90rplqllciyw-cuda_cccl-12.8.90-dev/include -Wl,-rpath -Wl,/nix/store/m8ibs4la66dyy0k27kh1ys8p5s415mnq-ollama-0.12.0/lib -L/nix/store/addcyrkwfz2ghah3vrqvda547xafpgsa-cuda_cudart-12.8.90-lib/lib -L/nix/store/63cf118cvd5vgc5p5fc1xqklqmd8830z-cuda_cudart-12.8.90-static/lib -L/nix/store/bibi1spv2x90xm58mvaa7291vchvj2w1-cuda_cudart-12.8.90-stubs/lib -L/nix/store/m5g1q3ipc9j924p0sjassdc681g7nirg-libcublas-12.8.4.1-lib/lib -L/nix/store/8cl68zf3gph4h625hq5hhhrfwzmhdqjc-libcublas-12.8.4.1-static/lib -L/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib -L/nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0 -L/nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib/lib -L/nix/store/yd0x68897m6pv78k290xpp55nsb66hnv-gcc-14.3.0-lib/lib
````

So for a significant part of the build, my 16-core server sits working on 1 core.
