From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Sat, 23 May 2026 23:13:24 +0000
Message-ID: <519226.rc3293606084@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3255867411@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3255867411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3293606084
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    inherit (finalAttrs) src missingHashes patches;
> +    hash = "sha256-o0u9dAoo0sTEV+kjQg8TjRNAIcx8fqfk79HsDwAXriA=";
> +  };
> +
> +  postConfigure = ''
> +    cp -r ${electron.dist} electron-dist
> +    chmod u+w -R electron-dist
> +  '';

Do a `rg -C5 electron-dist` to see it's used often, only helps on darwin apparently but I don't have a macos machine to test on.
