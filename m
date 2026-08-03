From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisrs: init at 0.1.23
Date: Mon, 03 Aug 2026 19:29:01 +0000
Message-ID: <545837.rc3707090709@nixpkgs.nixlore.dev>
In-Reply-To: <545837.patch.1055f24e8f33@nixpkgs.nixlore.dev>
References: <545837@nixpkgs.nixlore.dev> <545837.patch.1055f24e8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545837#discussion_r3707090709
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  postInstall = ''
> +    installManPage contrib/whisrs.1 contrib/whisrsd.1
> +    install -Dm644 contrib/whisrs.service -t $out/lib/systemd/user
> +  '';
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/whisrsd";
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

Isn't this default?
