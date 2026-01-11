From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Sun, 11 Jan 2026 14:58:56 +0000
Message-ID: <469378.c3734709266@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3734709266
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `onnxruntime` can't parse the contents of `/nix/store/<hash>-clr-7.0.2/.info/version` using this PR. Problem appears to be a version number without at dash. The correct fix is unclear to me.
```bash
> cat /nix/store/<hash>-clr-7.0.2/.info/version
7.0.2
> cat /nix/store/<hash>-clr-6.4.3/.info/version
6.4.3-nixpkgs-60403
```
See [onnxruntime CMakeLists.txt](https://github.com/microsoft/onnxruntime/blob/v1.22.2/cmake/CMakeLists.txt#L310C5-L310C103)
