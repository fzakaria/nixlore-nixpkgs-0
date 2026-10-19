From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: more durable HIP patching
Date: Mon, 19 Oct 2026 11:29:38 +0000
Message-ID: <574457.c6266161307@nixpkgs.nixlore.dev>
In-Reply-To: <574457@nixpkgs.nixlore.dev>
References: <574457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574457#issuecomment-6266161307
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should remove patching blender and instead wrap it instead,

It’s likely possible (and `addDriverRunpath` exists for this purpose). However my understanding is that’s largely for when the lib is tied to something global (as Nvidia drivers are), and purely referring to it is preferred. My intuition is that rocmPackages (and `libamdhip64.so`) behaves more like cudaPackages than nvidiaPackages, but that could be wrong.

> That way the main blender build can be the same one with and without ROCm and shared in the cache.

This would only partly be the case. While HIP would then likely work in the regular build at runtime (though I haven’t tested), it would lack ahead-of-time kernels that save needing to compile them all at runtime, as `rocmPackages.clr` is needed to build the kernels ahead-of-time (see `WITH_CYCLES_HIP_BINARIES`). Further, if we manage to get HIP RT working again, that does require headers at build time. And I don’t think shipping a partial HIP experience in `pkgs.blender` and full one in `pkgsRocm.blender` is good UX.

So while this is a good idea, I do think this minimal PR should be merged in the interim and the above could be investigated and tested separately without blocking ROCm update.
