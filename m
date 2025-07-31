From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wyoming: faster-whisper: huggingface fails to download model
Date: Thu, 31 Jul 2025 23:52:42 +0000
Message-ID: <429974.c3141663711@nixpkgs.nixlore.dev>
In-Reply-To: <429974@nixpkgs.nixlore.dev>
References: <429974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429974#issuecomment-3141663711
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so we set `--data-dir` in wyoming-faster-whisper, which gets passed as `download_dir` into faster-whisper, which calls into huggingface_hub which downloads info any of the HF_* dirs. Faster-whisper then moves the final result into `download_dir`.

This means, whatever we store from huggingface is likely redundant. Therefore my choice would be `HF_HOME=/tmp`, which is a private /tmp instance due to `DynamicUser=true`.
