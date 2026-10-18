From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Sun, 18 Oct 2026 14:15:02 +0000
Message-ID: <570230.c6250946152@nixpkgs.nixlore.dev>
In-Reply-To: <570230@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#issuecomment-6250946152
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long-running evidence: I've used this branch as the speech input for my desktop
since the last rebuild this morning — Fcitx5-vinput posts audio to a small local
service that runs the packaged `openvino-genai` on the patched `intel-npu-driver`.

In 13.9 h of continuous uptime (`2ddccb85`, the current head) it served 402
transcription requests — 52 min of audio, median 5.6 s, longest 48 s — with no
failed requests and no restarts. It uses 1.9% of one core (~2.4 s CPU per
request) and holds 2.8 GB RSS. The NPU compile takes 66 s cold and 2 s from the
OpenVINO cache, so restarts are cheap. No `intel_vpu` errors in the kernel log.

More details: https://github.com/ryan4yin/nix-config/pull/472
