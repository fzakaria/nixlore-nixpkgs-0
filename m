From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ggml: init at 0.9.5, python3Packages.ggml-python: init at 0.0.37
Date: Wed, 14 Jan 2026 23:30:37 +0000
Message-ID: <480066.c3752177575@nixpkgs.nixlore.dev>
In-Reply-To: <480066@nixpkgs.nixlore.dev>
References: <480066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480066#issuecomment-3752177575
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unfortunately, I couldn't make `python3Packages.ggml-python` load `libggml.so` from `pkgs.ggml` as it expects an older version.
> 
> If it's the only consumer, why don't we just package an older version?

Well, people might want to use `ggml` as is, and thus it's probably better to have the latest version.
Also, injecting a system instance of `ggml` requires cumbersome patching on the `ggml-python` side.
Finally, we would need to make sure that `ggml` remains in sync with `ggml-python` which adds an extra failure point.

TBH, I'm not sure it's worth bothering.
