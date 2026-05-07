From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: enable gfxstream cargo feature
Date: Thu, 07 May 2026 12:30:05 +0000
Message-ID: <517528.c4397103692@nixpkgs.nixlore.dev>
In-Reply-To: <517528@nixpkgs.nixlore.dev>
References: <517528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517528#issuecomment-4397103692
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honest answer: not end-to-end. The PR proves `nix build .#crosvm` succeeds with the `gfxstream` feature on, that cargo's compile-time tests still pass, and that `libgfxstream_backend.so.0` ends up linked into the binary alongside `libvirglrenderer.so.1`. That demonstrates the rutabaga gfxstream backend is *built* into crosvm.

What it doesn't yet demonstrate is that a guest can actually allocate a `RUTABAGA_CAPSET_GFXSTREAM_VULKAN` context and that `vkCreateInstance` against the rutabaga ICD inside the guest succeeds. That requires running `vulkaninfo` (or equivalent) inside a crosvm VM with virtio-gpu enabled, which I haven't been able to do yet — my dev host hits a separate `KVM_RUN` EFAULT in the vhost-user-gpu path before any guest GPU consumer comes up. I'm tracking that under separate investigation; once it's resolved I'll post the `vulkaninfo` output here.

If "compile + link verified, runtime path tested via the rutabaga test harness" is sufficient to move forward in the meantime, happy to add a `passthru.tests` invocation that loads the gfxstream backend and enumerates capsets without spinning a full guest. Let me know which level of evidence you'd like before merge.
