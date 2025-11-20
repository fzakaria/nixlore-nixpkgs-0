From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Thu, 20 Nov 2025 18:50:51 +0000
Message-ID: <458947.rc2547266193@nixpkgs.nixlore.dev>
In-Reply-To: <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev> <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#discussion_r2547266193
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http-nu/package.nix b/pkgs/by-name/ht/http-nu/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  # Most tests require sandbox-incompatible operations:
> +  # - Integration tests (server_test, server_missing_host) require network and curl binary
> +  # - test_handler requires temporary filesystem writes
> +  # - Only test_engine could run in sandbox, but selective enablement adds maintenance burden
> +  doCheck = false;
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";

  passthru.updateScript = nix-update-script { };

```
