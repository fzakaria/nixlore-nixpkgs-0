From: "GabrielReynes" <GabrielReynes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix Vulkan ICD discovery
Date: Sun, 12 Apr 2026 12:18:15 +0000
Message-ID: <509225.c4231488205@nixpkgs.nixlore.dev>
In-Reply-To: <509225@nixpkgs.nixlore.dev>
References: <509225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509225#issuecomment-4231488205
X-GitHub-Login: GabrielReynes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @max06, thanks for the welcome and the review!

**Why:** Vivaldi bundles its own `libvulkan.so.1` (the upstream Vulkan loader), which doesn't know about NixOS's `/run/opengl-driver/share/vulkan/icd.d/` directory. Without that search path, the Vulkan loader finds zero ICD drivers, so any Vulkan-dependent feature (WebGPU, Vulkan compositing) silently fails.

**How to verify:**

1. Open the DevTools console and run:
   ```js
   await navigator.gpu.requestAdapter()
   ```
   - **Without the fix:** returns `null`
   - **With the fix:** returns a `GPUAdapter` object

2. Vulkan compositing can also be tested by launching with `--enable-features=Vulkan` and checking `vivaldi://gpu` for "Vulkan: Enabled".

3. For a deeper look, launch Vivaldi with `VK_LOADER_DEBUG=all` and check stderr. Without the fix, the loader searches paths like `/etc/vulkan/icd.d/` and `/usr/share/vulkan/icd.d/` and finds no ICD manifests. With the fix, it finds `/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.x86_64.json`.
