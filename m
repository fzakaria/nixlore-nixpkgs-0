From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixfmt-rs: init at 0.1.4
Date: Sun, 03 May 2026 08:41:36 +0000
Message-ID: <515926.rc3177860159@nixpkgs.nixlore.dev>
In-Reply-To: <515926.patch.baf250e5c616@nixpkgs.nixlore.dev>
References: <515926@nixpkgs.nixlore.dev> <515926.patch.baf250e5c616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515926#discussion_r3177860159
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-rs/package.nix b/pkgs/by-name/ni/nixfmt-rs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-fadjOtfB8bFuhTN9mAmi2A526boW7Aje39IBjdxszok=";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  nativeCheckInputs = [ nixfmt ];

```suggestion
  nativeCheckInputs = [
    gitMinimal
    nixfmt
  ];
```

Otherwise a test fails:

```
---- mergetool_formats_and_merges_non_conflicting_change stdout ----

thread 'mergetool_formats_and_merges_non_conflicting_change' (3047) panicked at tests/cli.rs:384:5:
stderr="failed to run git merge-file: No such file or directory (os error 2)\n"
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    mergetool_formats_and_merges_non_conflicting_change

test result: FAILED. 26 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s
```
