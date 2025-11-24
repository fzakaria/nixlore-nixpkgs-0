From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.torch: cudnn runtime compilation fails - libnvrtc not in runpath
Date: Mon, 24 Nov 2025 18:06:41 +0000
Message-ID: <461334.c3572078959@nixpkgs.nixlore.dev>
In-Reply-To: <461334@nixpkgs.nixlore.dev>
References: <461334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461334#issuecomment-3572078959
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>`Warning: CUDNN_STATUS_NOT_SUPPORTED_RUNTIME_PREREQUISITE_MISSING; Reason: Could not open libnvrtc at: this->libnvrtc == nullptr`

Could it be it's libcudnn trying to load libnvrtc, and doing that before torch (which does know the location) has

Could you re-run your test with `LD_DEBUG=libs`, and locate the "using DT_RUNPATH from ..." bit relating to the libnvrtc look-up? Ty
