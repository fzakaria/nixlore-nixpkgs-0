From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: remove compilers from the runtime closure
Date: Sat, 14 Nov 2026 03:33:47 +0000
Message-ID: <583312.c6871048669@nixpkgs.nixlore.dev>
In-Reply-To: <583312@nixpkgs.nixlore.dev>
References: <583312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583312#issuecomment-6871048669
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified on x86_64-linux with a local build:
- closure 3,130,769,136 B → 1,082,292,744 B (−65.4%), rustc/llvm/gcc/glibc-dev dropped
- librustdesk.so 39,698,680 → 31,892,136 B; DT_NEEDED 36 → 36; exported symbols 342 → 342; ldd shows no missing libraries
- libapp.so byte-identical; RUNPATH drops only the rustc entry (24 → 23)
- GUI smoke test: main window, settings, remote session to a Windows host (screen + input), clean teardown

Both changes are needed — rpath=false removes rustc/llvm, dontStrip removes the gcc/glibc dev paths.

@JohnRTitor would you mind taking a look? You reviewed and merged #577915, which touched the same file.
