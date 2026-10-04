From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Sun, 04 Oct 2026 16:19:20 +0000
Message-ID: <478061.rc4178412389@nixpkgs.nixlore.dev>
In-Reply-To: <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r4178412389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -170,10 +210,13 @@ stdenv.mkDerivation rec {
> [...]
> +    pushd ../../${finalAttrs.passthru.xyce_src.name}
> +
> +    VER_MAJOR_MINOR=${lib.versions.majorMinor finalAttrs.version}
> +
>      local docFiles=("doc/Users_Guide/Xyce_UG"
>        "doc/Reference_Guide/Xyce_RG"
> -      "doc/Release_Notes/Release_Notes_${lib.versions.majorMinor version}/Release_Notes_${lib.versions.majorMinor version}")
> +      "doc/Release_Notes/Release_Notes_''$VER_MAJOR_MINOR/Release_Notes_''$VER_MAJOR_MINOR")

```suggestion
      "doc/Release_Notes/Release_Notes_${verMajorMinor}/Release_Notes_${verMajorMinor}")
```
