From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Fri, 16 Jan 2026 13:52:10 +0000
Message-ID: <450587.rc2698596710@nixpkgs.nixlore.dev>
In-Reply-To: <450587.rc2698215974@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev> <450587.rc2698215974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#discussion_r2698596710
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -14,13 +15,12 @@
> [...]
> -  perl,
>    pkg-config,
>    python3Packages,
>    removeReferencesTo,
>    re2,
>    zlib,
> -  protobuf,
> +  protobuf_21,

Nice one! I can confirm that it works. I was able to build `onnxruntime` with the patched protobuf 32.1!

Should be make this override conditional on `cudaSuport`? It would prevent an additional `protobuf` rebuild when not using `cudaSupport`. Or does it actually make sense to ship the patch no matter what?
