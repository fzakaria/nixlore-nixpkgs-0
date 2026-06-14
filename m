From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 14:21:07 +0000
Message-ID: <523179.rc3409678074@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4493042837@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4493042837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3409678074
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/do-not-try-to-use-quantized-engine-that-does-not-work.patch b/pkgs/by-name/mu/music-assistant/do-not-try-to-use-quantized-engine-that-does-not-work.patch
> @@ -0,0 +1,23 @@
> [...]
> +--- a/music_assistant/providers/smart_fades/provider.py
> ++++ b/music_assistant/providers/smart_fades/provider.py
> +@@ -87,7 +87,7 @@ def _initialize_models(self) -> tuple[Any, ...]:
> +         beat_this_model = Spect2Frames(checkpoint_path="small0", device=self._device)
> +         # torch aarch64 wheels advertise fbgemm in supported_engines but its kernels are x86-only.
> +         is_arm = platform.machine().lower() in ("arm64", "aarch64", "armv8l", "armv7l")
> +-        preference = ("qnnpack", "fbgemm") if is_arm else ("fbgemm", "qnnpack")
> ++        preference = ("qnnpack") if is_arm else ("fbgemm")

```suggestion
+        preference = ("qnnpack",) if is_arm else ("fbgemm",)
```

to make them tuples and iterable
