From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: 1.19.24 -> 1.19.28
Date: Tue, 29 Sep 2026 10:36:03 +0000
Message-ID: <568190.rc4132409076@nixpkgs.nixlore.dev>
In-Reply-To: <568190.patch.85981abf4a81@nixpkgs.nixlore.dev>
References: <568190@nixpkgs.nixlore.dev> <568190.patch.85981abf4a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568190#discussion_r4132409076
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -38,31 +59,32 @@ in
> [...]
>          "sha256-Tgp3y120j5nqoBrDo7D9C0FcVO3TH5lf+/SoCjR+ikc=";
>    };
>  
> +  strictDeps = true;
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/wesnothd${suffix}";

Thank you for the update! Could you clarify why we need to set the check program explicitly here? The main program (which is used by versionCheckHook by default, so the `wesnoth` binary) also has the version output and seems to work fine with both `--help` and `--version` in headless environments.
