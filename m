From: "Sh3Rm4n" <Sh3Rm4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsongrep: init at 0.7.0
Date: Tue, 24 Mar 2026 10:31:19 +0000
Message-ID: <486338.rc2980545959@nixpkgs.nixlore.dev>
In-Reply-To: <486338.patch.d775f12b8d0d@nixpkgs.nixlore.dev>
References: <486338@nixpkgs.nixlore.dev> <486338.patch.d775f12b8d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486338#discussion_r2980545959
X-GitHub-Login: Sh3Rm4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsongrep/package.nix b/pkgs/by-name/js/jsongrep/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  cargoHash = "sha256-zAInnlduZdMEf5SakZahmgjndeZAN2ChPZo7F7mZpkQ=";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

While you are at it, you could add autocompletions as well:
```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd jg \
      --bash <($out/bin/jg generate shell bash) \
      --fish <($out/bin/jg generate shell fish) \
      --zsh <($out/bin/jg generate shell zsh)
  '';
```
