From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-solo5: init at 1.3.3
Date: Tue, 18 Aug 2026 15:46:52 +0000
Message-ID: <553960.rc3805672460@nixpkgs.nixlore.dev>
In-Reply-To: <553960.patch.58751d0f35c4@nixpkgs.nixlore.dev>
References: <553960@nixpkgs.nixlore.dev> <553960.patch.58751d0f35c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553960#discussion_r3805672460
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +        inherit (finalAttrs.finalPackage) version src;
> +        sourceRoot = "${finalAttrs.finalPackage.src.name}/example";
> +
> +        __structuredAttrs = true;
> +
> +        nativeBuildInputs = [
> +          finalAttrs.finalPackage
> +          solo5

Is it worth adding this to `propagatedNativeBuildInputs`? Or wrapping the ocaml binary in some way so that it can always access solo5?
