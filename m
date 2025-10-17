From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: 0.12.3 -> 0.12.5
Date: Fri, 17 Oct 2025 18:01:08 +0000
Message-ID: <452000.c3416553170@nixpkgs.nixlore.dev>
In-Reply-To: <452000@nixpkgs.nixlore.dev>
References: <452000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452000#issuecomment-3416553170
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ollama-rocm` was able to build after a garbage collection. It doesn't seem to work correctly, though; after a model is loaded, once it's prompted it crashes. That seems strange, since even though I'm currently using an integrated GPU that's not supported, it should fall back to a CPU runner. I don't know whether a supported GPU would have this issue or not. I can't figure out what's going wrong.

Crash error:
```
Error: model runner has unexpectedly stopped, this may be due to resource limitations or an internal error, check ollama server logs for details
```

Relevant server log:
```
:0:rocdevice.cpp            :2994: 35510988818 us:  Callback: Queue 0x7f0ea1e00000 aborting with error : HSA_STATUS_ERROR_MEMORY_APERTURE_VIOLATION: The agent attempted to access memory beyond the largest legal address. code: 0x29
```
