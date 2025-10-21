From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: init at 0.11.2
Date: Tue, 21 Oct 2025 20:46:47 +0000
Message-ID: <454310.rc2449659601@nixpkgs.nixlore.dev>
In-Reply-To: <454310.rc2449645886@nixpkgs.nixlore.dev>
References: <454310@nixpkgs.nixlore.dev> <454310.rc2449645886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454310#discussion_r2449659601
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sigsum/package.nix b/pkgs/by-name/si/sigsum/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  excludedPackages = [ "./test" ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/sigsum-key";

I don't think it makes sense to set a `mainProgram` here, since the different tools are used for different tasks and (at least for me) it's not clear which one should be the "default". The versionCheckHook only supports one program, so I had to pick one there, but I could have also used `sigsum-submit` or `sigsum-verify` here for example.
