From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtk: 0.50.0 -> 1.0.1
Date: Sun, 18 Oct 2026 12:09:40 +0000
Message-ID: <575549.rc4306956523@nixpkgs.nixlore.dev>
In-Reply-To: <575549.patch.e529d68ad3bc@nixpkgs.nixlore.dev>
References: <575549@nixpkgs.nixlore.dev> <575549.patch.e529d68ad3bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575549#discussion_r4306956523
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
> @@ -45,14 +57,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      # Waits on a shim subprocess that never gets scheduled inside the build sandbox, so it only ever
>      # fails on its own 60s timeout.
>      "--skip=signalled_run_still_prints_captured_output"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Binding a loopback TCP socket is blocked in the Darwin build sandbox.
> +    "--skip=curl_forwards_piped_stdin_body"
> +    "--skip=hooks::session_start::probe_identity::probe_rejects_a_stranger_on_the_port"

```suggestion
```
Please set `__darwinAllowLocalNetworking = true;` instead.
