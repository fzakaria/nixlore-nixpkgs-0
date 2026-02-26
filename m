From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosspatch: init at 1.1.5
Date: Thu, 26 Feb 2026 19:45:33 +0000
Message-ID: <494465.rc2860977961@nixpkgs.nixlore.dev>
In-Reply-To: <494465.patch.f050240f8f65@nixpkgs.nixlore.dev>
References: <494465@nixpkgs.nixlore.dev> <494465.patch.f050240f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494465#discussion_r2860977961
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosspatch/package.nix b/pkgs/by-name/cr/crosspatch/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    meta.mainProgram = "CrossPatchParser";
> +  };
> +
> +  crosspatch = writeShellApplication {
> +    inherit name;
> +    runtimeInputs = [ python ];
> +    text = ''python "${patchedSrc}/src/CrossPatch.py"'';
> +  };

maybe this could be a wrapper instead. see https://github.com/NixOS/nixpkgs/blob/61ca32080b574911d3b87c92053b08a379c2d77d/doc/stdenv/stdenv.chapter.md?plain=1#L1147
