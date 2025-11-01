From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: relax disallowedRequisites to disallowedReferences to fix cuda build
Date: Sat, 01 Nov 2025 02:26:42 +0000
Message-ID: <457391.c3475464325@nixpkgs.nixlore.dev>
In-Reply-To: <457391@nixpkgs.nixlore.dev>
References: <457391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457391#issuecomment-3475464325
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, this is an actual issue and not in firefox either. What I'm trying to say is that while firefox reveals the issue and it may have been detected due to a change in the cuda package set, the real issue (again, if I understand correctly) is onnxruntime depending on nvcc at runtime.

EDIT: It seems like the hashes for the `nvcc` package end up in `libonnxruntime_providers_cuda.so` in onnxruntime (strings and then grep for the nvcc derivation hash), which in return probably results in nix adding `nvcc` as a runtime dependency.
