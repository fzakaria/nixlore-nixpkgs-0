From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate 0.17.0-beta2
Date: Thu, 05 Feb 2026 03:50:04 +0000
Message-ID: <483174.c3850912597@nixpkgs.nixlore.dev>
In-Reply-To: <483174@nixpkgs.nixlore.dev>
References: <483174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483174#issuecomment-3850912597
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it at all feasible for us to build to introduce derivations to build Tensorflow from source, instead of consuming binary wheels?

Tough. Certainly not a simple feat, but we have done it in the past, so also not impossible and other distros (e.g. Arch) are doing it.

> If I understand correctly, your work on ai-edge-litert was to move away from onnxruntime but it seems like Frigate 17 will rely on it again via sherpa-onnx, unless we patch that out too?

What I actually replaced was the tensorflow binary wheel with the ai-edge-litert binary wheel, which does not come with another protobuf build. When I did that I checked upstream and already found they'd use full tensorflow in 0.17.0, so we'll have to check how to manage that down the road.

The sherpa-onnx dependencies look like a big vendoring mess. I hope we can clean that up somewhat before we adopt it.
