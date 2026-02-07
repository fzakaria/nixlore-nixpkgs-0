From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm-schema-gen: init at 0.20.2
Date: Sat, 07 Feb 2026 12:43:59 +0000
Message-ID: <487946.rc2777501616@nixpkgs.nixlore.dev>
In-Reply-To: <487946.patch.fc5a23429c44@nixpkgs.nixlore.dev>
References: <487946@nixpkgs.nixlore.dev> <487946.patch.fc5a23429c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487946#discussion_r2777501616
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helm-schema-gen/package.nix b/pkgs/by-name/he/helm-schema-gen/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    ln -s $out/helm-schema-gen/bin/helm-schema $out/bin/helm-schema-gen
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [versionCheckHook];
> +  versionCheckProgram = "${placeholder "out"}/bin/helm-schema-gen";
> +  versionCheckProgramArg = ["--version"];
> +

`nativeInstallCheckInputs = [versionCheckHook];` and `versionCheckProgramArg = ["--version"];` use atypical list formatting compared to other packages. Please match the common style with spaces inside list literals to keep this file consistent with nixpkgs conventions.
