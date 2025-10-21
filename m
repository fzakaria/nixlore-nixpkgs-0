From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.onnxruntime: add ROCm support
Date: Tue, 21 Oct 2025 20:44:49 +0000
Message-ID: <436498.c3429491715@nixpkgs.nixlore.dev>
In-Reply-To: <436498@nixpkgs.nixlore.dev>
References: <436498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436498#issuecomment-3429491715
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The onnxruntime package is a dependency of firefox after #436667.  
I'm not comfortable with ROCm packages like `clr` getting linked into firefox via onnxruntime. I don't believe AMD's codebases are of sufficiently high quality in terms of trying to avoid UB or testing with sanitizers or general care to be linked into a browser without being a security hazard. A browser is in many ways one of the most dangerous places to embed libraries that aren't up to scratch.

If someone attempts this I recommend making sure that browsers that depend on `onnxruntime` continue getting the CPU only version of `onnxruntime` even when `config.rocmSupport` is enabled.

cc @mweinelt
