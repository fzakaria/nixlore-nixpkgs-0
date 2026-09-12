From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sat, 12 Sep 2026 14:26:49 +0000
Message-ID: <559250.rc3996495605@nixpkgs.nixlore.dev>
In-Reply-To: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev> <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#discussion_r3996495605
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo-bin/update.sh b/pkgs/by-name/mo/mojo-bin/update.sh
> @@ -0,0 +1,93 @@
> [...]
> +  maxCore=$(wheel max-core "$maxVersion" \
> +    "max_core-$maxVersion-py3-none-manylinux_2_34_$tag.whl")
> +  mojo=$(wheel mojo "$version" "mojo-$version-py3-none-manylinux_2_34_$tag.whl")
> +  mojoCompiler=$(wheel mojo-compiler "$version" \
> +    "mojo_compiler-$version-py3-none-manylinux_2_34_$tag.whl")
> +  mojoLldbLibs=$(wheel mojo-lldb-libs "$version" \
> +    "mojo_lldb_libs-$version-py3-none-manylinux_2_34_$tag.whl")
> +  systemJson=$(jq --null-input --compact-output \

We avoid hardcoding wheel tags here.

```suggestion
for systemAndWheelTag in \
  x86_64-linux:manylinux_2_34_x86_64 \
  aarch64-linux:manylinux_2_34_aarch64 \
  aarch64-darwin:macosx_13_0_arm64
do
  system=${systemAndWheelTag%%:*}
  wheelTag=${systemAndWheelTag#*:}
  maxCore=$(wheel max-core "$maxVersion" \
    "max_core-$maxVersion-py3-none-$wheelTag.whl")
  mojo=$(wheel mojo "$version" \
    "mojo-$version-py3-none-$wheelTag.whl")
  mojoCompiler=$(wheel mojo-compiler "$version" \
    "mojo_compiler-$version-py3-none-$wheelTag.whl")
  mojoLldbLibs=$(wheel mojo-lldb-libs "$version" \
    "mojo_lldb_libs-$version-py3-none-$wheelTag.whl")
```
