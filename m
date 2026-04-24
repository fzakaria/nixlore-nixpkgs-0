From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veila: init at 0.4.0
Date: Fri, 24 Apr 2026 17:45:05 +0000
Message-ID: <511803.rc3139401500@nixpkgs.nixlore.dev>
In-Reply-To: <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
References: <511803@nixpkgs.nixlore.dev> <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511803#discussion_r3139401500
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veila/package.nix b/pkgs/by-name/ve/veila/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      echo "failed to find release binaries under target/"
> +      find target -maxdepth 4 -type f -perm -0100 -print
> +      exit 1
> +    fi
> +
> +    install -Dm755 "$veila_bin" "$out/bin/veila"
> +    install -Dm755 "$veilad_bin" "$out/bin/veilad"
> +    install -Dm755 "$curtain_bin" "$out/bin/veila-curtain"

I think `buildRustPackage` does this automatically 🤔 

Can you use `postInstall` instead for the rest?
