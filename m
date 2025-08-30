From: "yklcs" <yklcs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.triton-bin: fails to find /sbin/ldconfig, torch.compile doesn't work for torch-bin as a result
Date: Sat, 30 Aug 2025 02:44:06 +0000
Message-ID: <426296.c3238881351@nixpkgs.nixlore.dev>
In-Reply-To: <426296@nixpkgs.nixlore.dev>
References: <426296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426296#issuecomment-3238881351
X-GitHub-Login: yklcs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is to set `TRITON_LIBCUDA_PATH`, which triggers an early return without calling `ldconfig`.

https://github.com/triton-lang/triton/blob/057c9f0e6ac1db13754b7b1e9d040f8e635b4772/third_party/nvidia/backend/driver.py#L21-L42
