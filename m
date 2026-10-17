From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sat, 17 Oct 2026 23:29:39 +0000
Message-ID: <575183.rc4304969068@nixpkgs.nixlore.dev>
In-Reply-To: <575183.rc4303305739@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev> <575183.rc4303305739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#discussion_r4304969068
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp-sycl/package.nix b/pkgs/by-name/ll/llama-cpp-sycl/package.nix
> @@ -0,0 +1,10 @@
> +{ intel-oneapi-toolkit, llama-cpp }:
> +
> +# nixpkgs-update: no auto update
> +(llama-cpp.override { syclSupport = true; }).overrideAttrs (oldAttrs: {
> +  meta = oldAttrs.meta // {
> +    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
> +    inherit (oldAttrs.meta) description;
> +    inherit (intel-oneapi-toolkit.meta) platforms;

Done, thanks. It is MIT AND (Apache-2.0 WITH LLVM-exception) when syclSupport is set.
