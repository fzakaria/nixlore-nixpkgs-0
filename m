From: "GabrielReynes" <GabrielReynes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix Vulkan ICD discovery
Date: Sun, 12 Apr 2026 14:11:28 +0000
Message-ID: <509225.c4231669340@nixpkgs.nixlore.dev>
In-Reply-To: <509225@nixpkgs.nixlore.dev>
References: <509225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509225#issuecomment-4231669340
X-GitHub-Login: GabrielReynes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further testing with a fresh profile, I can confirm that `ignore-gpu-blocklist` is also needed for WebGPU — at least on NVIDIA proprietary drivers. Without it, Chromium's internal blocklist prevents Dawn from exposing a hardware adapter even when the Vulkan ICD is correctly discovered.

The feature status on a fresh profile shows `webgpu: enabled` but `vulkan: disabled_off`, which means the API is exposed but Dawn won't use the Vulkan backend.

The two issues are independent: without this change, Vulkan ICD discovery is broken and Vulkan can never work. With this change, ICD discovery works, and `ignore-gpu-blocklist` can then unlock WebGPU on blocklisted GPU/driver combinations.
