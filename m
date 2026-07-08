From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] probex: init at 0.1.17
Date: Wed, 08 Jul 2026 12:58:48 +0000
Message-ID: <492661.rc3544113663@nixpkgs.nixlore.dev>
In-Reply-To: <492661.patch.02148bad671d@nixpkgs.nixlore.dev>
References: <492661@nixpkgs.nixlore.dev> <492661.patch.02148bad671d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492661#discussion_r3544113663
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/probex/package.nix b/pkgs/by-name/pr/probex/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    url = "https://github.com/saadeghi/daisyui/releases/download/v5.5.14/daisyui-theme.mjs";
> +    sha256 = "sha256-PPO2fLQ7eB+ROYnpmK5q2LHIoWUE+EcxYmvjC+gzgSw=";
> +  };
> +
> +  # Phase 1: Build eBPF binary
> +  # nixpkgs rustc ships with precompiled BPF targets (since NixOS/nixpkgs#382166),
> +  # so no nightly or -Z build-std=core needed.
> +  probex-ebpf-binary = stdenv.mkDerivation {

I'm getting a build error for this and the other subpackage

```

error: no matching package named `anyhow` found
location searched: directory source `/nix/store/pa9gpsvwc7cpl2rpq513z5sjv09a6i17-cargo-deps-vendor` (which is replacing registry `crates-io`)
required by package `probex v0.1.17 (/build/source/probex)`
note: offline mode (via `--offline`) can sometimes cause surprising resolution failures
help: if this error is too confusing you may wish to retry without `--offline`

```
