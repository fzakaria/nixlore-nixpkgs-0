From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:49 +0000
Message-ID: <463497.rc2712683235@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712683235
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,113 +1,416 @@
> [...]
> +      mkdir -p $out
> +      cp -r '${flatbuffers-src}/.' $out/
> +
> +      substituteInPlace $out/CMakeLists.txt \
> +        --replace-fail 'if(NOT DEFINED FLATBUFFERS_LOCALE_INDEPENDENT)
> +      include(CheckCXXSymbolExists)' 'include(CheckCXXSymbolExists)
> +    if(NOT DEFINED FLATBUFFERS_LOCALE_INDEPENDENT)'
> +

Inconsistent indentation in this runCommand block. The content inside the script should be consistently indented, but lines 165-172 use extra indentation compared to the rest of the file's style.
```suggestion
    mkdir -p $out
    cp -r '${flatbuffers-src}/.' $out/

    substituteInPlace $out/CMakeLists.txt \
      --replace-fail 'if(NOT DEFINED FLATBUFFERS_LOCALE_INDEPENDENT)
      include(CheckCXXSymbolExists)' 'include(CheckCXXSymbolExists)
    if(NOT DEFINED FLATBUFFERS_LOCALE_INDEPENDENT)'
```
