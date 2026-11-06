From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Fri, 06 Nov 2026 23:11:24 +0000
Message-ID: <550828.rc4498596962@nixpkgs.nixlore.dev>
In-Reply-To: <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r4498596962
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glci/package.nix b/pkgs/by-name/gl/glci/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    wrapProgram $out/bin/glci --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
> +  '';
> +
> +  passthru.tests.version = runCommand "glci-version-test" { } ''
> +    ${finalAttrs.finalPackage}/bin/glci version 2>&1 \
> +      | grep -F ${finalAttrs.src.rev}
> +    touch $out
> +  '';

Use `nativeInstallCheckInputs = [ versionCheckHook ];` instead.
