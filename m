From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glslang: modernize
Date: Tue, 06 Jan 2026 16:24:27 +0000
Message-ID: <477412.rc2665496400@nixpkgs.nixlore.dev>
In-Reply-To: <477412.rc2665418288@nixpkgs.nixlore.dev>
References: <477412@nixpkgs.nixlore.dev> <477412.rc2665418288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477412#discussion_r2665496400
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glslang/package.nix b/pkgs/by-name/gl/glslang/package.nix
> @@ -26,48 +24,32 @@ stdenv.mkDerivation rec {
>      "dev"
>    ];
>  
> -  # These get set at all-packages, keep onto them for child drvs
> -  passthru = {
> -    spirv-tools = spirv-tools;
> -    spirv-headers = spirv-headers;
> -  };

They were previously pinned in case someone wanted to rely on the same versions as glslang, see https://github.com/nixos/nixpkgs/commit/00946dc283ad0b3018490331802b77e16731a1f1.

I moved them to propagated since without this patch `spirv-tools` and spirv-headers are built as subprojects and installed. Some packages rely on `spirv-tools` being present when `glslang` is in buildInputs, e.g., `shader-slang`.
