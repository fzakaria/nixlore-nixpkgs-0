From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-solo5: init at 1.3.3
Date: Tue, 18 Aug 2026 17:32:34 +0000
Message-ID: <553960.rc3806434909@nixpkgs.nixlore.dev>
In-Reply-To: <553960.patch.58751d0f35c4@nixpkgs.nixlore.dev>
References: <553960@nixpkgs.nixlore.dev> <553960.patch.58751d0f35c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553960#discussion_r3806434909
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +  solo5,
> +  target ?
> +    if stdenv.targetPlatform.isx86_64 then
> +      "x86_64-solo5-none-static"
> +    else if stdenv.targetPlatform.isAarch64 then
> +      "aarch64-solo5-none-static"
> +    else
> +      throw "ocaml-solo5 does not support ${stdenv.targetPlatform.system}",

Another quick review (not quite relevant to this PR but people here may want to know):

`pkgs.solo5` in Nixpkgs does not support aarch64 because its dependency `syslinux` does not.
