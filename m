From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onnxruntime: Crashes on AMD due to OpenVINO
Date: Thu, 05 Nov 2026 22:30:05 +0000
Message-ID: <560185.c6671226093@nixpkgs.nixlore.dev>
In-Reply-To: <560185@nixpkgs.nixlore.dev>
References: <560185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560185#issuecomment-6671226093
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that the `ONEAPI_DEVICE_SELECTOR` fix doesn't work if used in a server environment where you have neither dGPU nor iGPU (at least in my case)

i had to recompile onnxruntime with `openvinoSupport = false` to make it work for immich. this might be because of LTO like in #573088, since the error occurs in `libopenvino_intel_cpu_plugin.so`
