From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia: split patchelf invocations
Date: Tue, 20 Oct 2026 14:30:47 +0000
Message-ID: <576397.rc4326174791@nixpkgs.nixlore.dev>
In-Reply-To: <576397.patch.70ec0449ae1b@nixpkgs.nixlore.dev>
References: <576397@nixpkgs.nixlore.dev> <576397.patch.70ec0449ae1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576397#discussion_r4326174791
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -200,8 +200,8 @@ installPhase() {
>                  install -Dm755 $i $bin/bin/$i
>                  # unmodified binary backup for mounting in containers
>                  install -Dm755 $i $bin/origBin/$i
> -                patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -                    --set-rpath $out/lib:$libPath $bin/bin/$i
> +                patchelf --set-rpath "$out/lib:$libPath" "$bin/bin/$i"

```suggestion
                # Two separate patchelf invocations to workaround
                # https://github.com/NixOS/nixpkgs/issues/576412
                patchelf --set-rpath "$out/lib:$libPath" "$bin/bin/$i"
```
