From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Tue, 06 Oct 2026 01:18:13 +0000
Message-ID: <570230.rc4190580999@nixpkgs.nixlore.dev>
In-Reply-To: <570230.rc4187925184@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.rc4187925184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4190580999
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +      openvino_intel_npu_vm_runtime \
> +      -- -j"$NIX_BUILD_CORES"
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    cmake --install build --component CiD

The other two are fixed. This one can't use the hook: `ninja install` pulls every component, and there's no per-component target, only `cmake --install --component`. Upstream's docs use that for CiD.
