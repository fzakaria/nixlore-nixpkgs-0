From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-backgroundremoval: 1.1.13 -> 1.3.7
Date: Thu, 09 Jul 2026 15:50:33 +0000
Message-ID: <502950.c4927002242@nixpkgs.nixlore.dev>
In-Reply-To: <502950@nixpkgs.nixlore.dev>
References: <502950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502950#issuecomment-4927002242
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes — good instinct. The binaries in the standard nixpkgs cache (`cache.nixos.org`) are **CPU-only**.

The plugin itself just links against the top-level `onnxruntime`, and nixpkgs' `onnxruntime` defaults `rocmSupport`/`cudaSupport` to `false` (they follow `config.rocmSupport` / `config.cudaSupport`, both off by default). The "auto-detected at build time" line means the plugin picks up whatever execution providers the `onnxruntime` it's built against was compiled with — it doesn't turn ROCm on by itself. Since nobody ships a ROCm-enabled `onnxruntime` to the default cache, you'll need to rebuild locally to get ROCm.

Two ways to do it:

**1. Global (simplest, but a mass rebuild):** enable ROCm for all packages.
- NixOS: `nixpkgs.config.rocmSupport = true;`
- non-NixOS: put `{ rocmSupport = true; }` in `~/.config/nixpkgs/config.nix`

**2. Targeted overlay (only rebuilds this plugin's onnxruntime):**
```nix
nixpkgs.overlays = [
  (final: prev: {
    obs-studio-plugins = prev.obs-studio-plugins // {
      obs-backgroundremoval = prev.obs-studio-plugins.obs-backgroundremoval.override {
        onnxruntime = prev.onnxruntime.override { rocmSupport = true; };
      };
    };
  })
];
```

Either way expect a fairly long compile — the ROCm-enabled `onnxruntime` isn't in the binary cache. Once built, the ROCm execution provider will be present and get used automatically (that's the ~10% GPU utilization I saw on the W7500).

For what it's worth, I run with `rocmSupport = true` enabled globally in my config, so my `obs-backgroundremoval` picks up ROCm this way — the only real downside is that the `onnxruntime` rebuild is a bit slow since it's not cached.
