From: "llafon-analytics" <llafon-analytics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: patched Discord Canary NVENC screenshare regresses after NVIDIA kernel-modules refactor
Date: Tue, 26 May 2026 09:50:20 +0000
Message-ID: <523958.c4543041610@nixpkgs.nixlore.dev>
In-Reply-To: <523958@nixpkgs.nixlore.dev>
References: <523958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523958#issuecomment-4543041610
X-GitHub-Login: llafon-analytics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers. I’ll try to provide a more controlled comparison as soon as possible — ideally tonight, otherwise later this week.

My current understanding is that #521343 may fix a related but slightly different failure mode: Discord not finding the NVIDIA/NVENC runtime libraries through its wrapper environment. In my case, the encoder path appears to be detected, but the stream still gets stuck at `0 x 0`, `0 fps`, and `0 frames encoded`. So I’m not fully convinced yet that #521343 alone can fix this specific issue, but I agree it is worth testing explicitly to rule out the Discord-side runtime path hypothesis.

My plan is to collect `LD_DEBUG` output for three cases:

1. **Pre-refactor NVIDIA driver recipe**
   - Expected result: Discord Canary screenshare with NVENC works.
   - This will be the working baseline.

2. **Post-refactor NVIDIA driver recipe**
   - Expected result: Discord Canary detects the encoder path, but the stream remains stuck at `0 x 0`, `0 fps`, and `0 frames encoded`.
   - This is the currently broken case.

3. **Post-refactor NVIDIA driver recipe + Discord package including #521343**
   - This will test whether the Discord-side `LD_LIBRARY_PATH` / driver runtime path fix is sufficient to resolve this failure mode.

For each case, I’ll try to keep the test scenario identical:

- same Discord Canary package / patched Discord setup where applicable;
- same NVIDIA upstream driver version if possible;
- same Wayland session / compositor;
- same screenshare target;
- same Discord voice/video settings;
- same NVENC screenshare attempt.

I’ll launch Discord with:

```bash
LD_DEBUG=libs,files \
LD_DEBUG_OUTPUT=/tmp/discord-ld-debug/discord-canary \
./result/bin/DiscordCanary
```

Then I’ll filter the generated logs for NVIDIA / CUDA / NVENC / EGL / Vulkan / GBM / Wayland-related libraries with:

```bash
grep -Ei \
  'nvidia|nvenc|cuda|vulkan|egl|gbm|glx|libdrm|wayland|dmabuf|encode|not found|error' \
  /tmp/discord-ld-debug/discord-canary.* \
  > filtered-ld-debug.txt
```

The goal is to compare whether the broken case loads different NVIDIA/EGL/Vulkan/GBM libraries, misses some libraries, or whether the dynamic linker output looks effectively equivalent while the runtime screenshare pipeline still fails.

I’ll provide the filtered outputs for the three cases, plus relevant diffs if they are useful.

If maintainers have other ideas for useful tests or specific things I should compare in the logs, please let me know. I’ll be happy to run additional checks.
