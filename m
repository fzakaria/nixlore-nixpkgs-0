From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Wed, 14 Oct 2026 14:13:01 +0000
Message-ID: <572577.rc4271916326@nixpkgs.nixlore.dev>
In-Reply-To: <572577.patch.707a850c5391@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev> <572577.patch.707a850c5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#discussion_r4271916326
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    substituteInPlace src/dispatcher.rs \
> +      --replace-fail '"sh"' '"${runtimeShell}"' \
> +      --replace-fail '"notify-send"' '"${lib.getExe' libnotify "notify-send"}"'
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 config.toml.example \
> +      $out/share/bezel/config.toml.example

might be good to put this under share/doc instead
