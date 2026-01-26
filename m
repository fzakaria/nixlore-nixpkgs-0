From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyoming-faster-whisper: 2.5.0 -> 3.1.0
Date: Mon, 26 Jan 2026 12:15:50 +0000
Message-ID: <458162.c3799280336@nixpkgs.nixlore.dev>
In-Reply-To: <458162@nixpkgs.nixlore.dev>
References: <458162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458162#issuecomment-3799280336
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [this comment](https://github.com/rhasspy/wyoming-faster-whisper/issues/66#issuecomment-3473609690) `wyoming-faster-whisper` `3.0.0` and up supports using [Nvidia's parakeet model](https://huggingface.co/nvidia/parakeet-tdt-0.6b-v3) with `--stt-library sherpa`. This model has a very high real time factor and a lower word error rate than whisper on [Open ASR Leaderboard](https://huggingface.co/spaces/hf-audio/open_asr_leaderboard)

### Update progress tracking:
Requirements from [wyoming-faster-whisper/pyproject.toml](https://github.com/rhasspy/wyoming-faster-whisper/blob/main/pyproject.toml)
```toml
[project.optional-dependencies]
dev = [
    "black",
    "flake8",
    "isort",
    "mypy",
    "pylint",
    "pytest",
    "pytest-asyncio",
]
transformers = [
    "transformers[torch]==4.52.4",
]
sherpa = [
    "sherpa-onnx==1.12.15",
]
onnx_asr = [
    "onnx-asr[cpu,hub]==0.7.0",
]
```
Optional dependencies availability in nixpkgs:
- [x] python3Packages.transformers
- [x] python3Packages.transformers.optional-dependencies.torch
- [x] python3Packages.sherpa-onnx
- - #347526
- - #483174 (includes sherpa-onnx)
- - #489829
- [x] python3Packages.onnx-asr
- - #490362
- [x] python3Packages.onnx-asr.optional-dependencies.cpu
- - #490362
- [x] python3Packages.onnx-asr.optional-dependencies.hub
- - #490362

### NixOS module adjustments:
`services.wyoming.faster-whisper.servers.<name>.useTransformers` will need to be replaced with `services.wyoming.faster-whisper.servers.<name>.sttLibrary` after the 3.0.2 update because `--use-transformers` was replaced by `--stt-library`
