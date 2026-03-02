From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluvio: init at 0.18.1
Date: Mon, 02 Mar 2026 12:50:46 +0000
Message-ID: <495549.rc2872270330@nixpkgs.nixlore.dev>
In-Reply-To: <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
References: <495549@nixpkgs.nixlore.dev> <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495549#discussion_r2872270330
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluvio/package.nix b/pkgs/by-name/fl/fluvio/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  # necessary asset generation but i didnt want to have to use mkDerivation because of it
> +  preBuild = ''
> +    make -C k8-util/helm package
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion --cmd fluvio \

`installShellFiles` needs to be added to the `nativeBuildInputs` to use `installShellCompletion` here
