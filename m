From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: update to 20261201_a and remove patches
Date: Mon, 07 Dec 2026 17:20:20 +0000
Message-ID: <596058.rc4829217083@nixpkgs.nixlore.dev>
In-Reply-To: <596058.patch.c388cdd92a07@nixpkgs.nixlore.dev>
References: <596058@nixpkgs.nixlore.dev> <596058.patch.c388cdd92a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596058#discussion_r4829217083
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
> @@ -85,11 +77,17 @@ stdenv.mkDerivation rec {
> [...]
> -      cp admin/wrapper.sh $out/bin/$i
> -      chmod 755 $out/bin/$i
> +    for i in ${finalAttrs.userExec} ; do
> +       makeWrapper $out/libexec/bin/$i $out/bin/$i \
> +          --set GAG_ROOT_DIR $out \
> +          --set GAG_PATH $out/etc \
> +          --set GAG_EXEC_SYSTEM libexec \
> +          --set GAG_GAG \$HOME/.gag \

```suggestion
          --run 'export GAG_GAG="$HOME/.gag"' \
```
`--set GAG_GAG \$HOME/.gag` stores a literal `$HOME`, breaking `SYSTEM/gag-process.sh`, which uses `$GAG_GAG/tmp/...` without further expansion; please use --run 'export GAG_GAG="$HOME/.gag"' so it expands at runtime.

(reviewed by ARES/Ergo @Gricad )
