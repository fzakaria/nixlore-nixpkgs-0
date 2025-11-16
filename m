From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imapgoose: init at 0.4.2
Date: Sun, 16 Nov 2025 03:48:00 +0000
Message-ID: <457095.rc2531141939@nixpkgs.nixlore.dev>
In-Reply-To: <457095.patch.4496435b18a2@nixpkgs.nixlore.dev>
References: <457095@nixpkgs.nixlore.dev> <457095.patch.4496435b18a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457095#discussion_r2531141939
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imapgoose/package.nix b/pkgs/by-name/im/imapgoose/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  subPackages = [
> +    "cmd/imapgoose"
> +    "cmd/capcheck"
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 imapgoose.1 -t $out/share/man/man1/
> +    install -Dm644 imapgoose.conf.5 -t $out/share/man/man5/

Use `nativeBuildInputs = [ installShellFiles ]` and `installManPage` command
