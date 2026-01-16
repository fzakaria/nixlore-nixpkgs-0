From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Fri, 16 Jan 2026 11:46:08 +0000
Message-ID: <450587.rc2698215974@nixpkgs.nixlore.dev>
In-Reply-To: <450587.patch.7dc4e470ad7d@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev> <450587.patch.7dc4e470ad7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#discussion_r2698215974
X-GitHub-Login: yuyuyureka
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

Can we use protobuf_29, the latest version which still builds with cuda, for now?

BTW, with 30+, the following commit introduces the build failure:
https://github.com/protocolbuffers/protobuf/commit/8f7aab29b21afb89ea0d6e2efeafd17ca71486a9
And this issue discusses the build failure with nvcc specifically: https://github.com/protocolbuffers/protobuf/issues/21542
