From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: init at 0.11.2
Date: Tue, 21 Oct 2025 20:40:24 +0000
Message-ID: <454310.rc2449645886@nixpkgs.nixlore.dev>
In-Reply-To: <454310.patch.401adf55dfc9@nixpkgs.nixlore.dev>
References: <454310@nixpkgs.nixlore.dev> <454310.patch.401adf55dfc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454310#discussion_r2449645886
X-GitHub-Login: dotlambda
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

Should we set `meta.mainProgram = "sigsum-key"` instead?
