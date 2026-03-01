From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluvio: init at 0.18.1
Date: Sun, 01 Mar 2026 21:30:56 +0000
Message-ID: <495549.rc2869830423@nixpkgs.nixlore.dev>
In-Reply-To: <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
References: <495549@nixpkgs.nixlore.dev> <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495549#discussion_r2869830423
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluvio/package.nix b/pkgs/by-name/fl/fluvio/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      --replace-fail '"dep:fluvio-sc-schema"' '"fluvio-sc-schema"'
> +  '';
> +
> +  # necessary asset generation but i didnt want to have to use mkDerivation because of it
> +  preBuild = ''
> +    make -C k8-util/helm package
> +  '';
> +

Lets also install the available shell completions (this need `installShellFiles` in `nativeBuildInputs` too):
```suggestion

  postInstall = ''
    installShellCompletion --cmd fluvio \
      --bash <($out/bin/fluvio completions bash) \
      --fish <($out/bin/fluvio completions fish) \
      --zsh <($out/bin/fluvio completions zsh)
  '';
```
