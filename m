From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sat, 17 Oct 2026 15:56:27 +0000
Message-ID: <575183.rc4303352098@nixpkgs.nixlore.dev>
In-Reply-To: <575183.patch.1b26ddb6cd15@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev> <575183.patch.1b26ddb6cd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#discussion_r4303352098
X-GitHub-Login: booxter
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

One more thing: if someone constructs `llama-cpp.override { syclSupport = true; }` they will have their platforms incorrect. I think this logic belongs to the main derivation nix file.

(While at it, I wonder if the _technically_ correct way to handle this is `lib.intersectLists` over base platforms and the SDK platforms. The result would be the same but it would express what is going on more explicitly.)
