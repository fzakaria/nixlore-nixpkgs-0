From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restate: 1.4.4 -> 1.5.1
Date: Thu, 02 Oct 2025 08:48:47 +0000
Message-ID: <447772.c3359933201@nixpkgs.nixlore.dev>
In-Reply-To: <447772@nixpkgs.nixlore.dev>
References: <447772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447772#issuecomment-3359933201
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: The `tokio_taskdump` feature is only currently supported on linux, on `aarch64`, `x86` and `x86_64`.
   --> /private/tmp/nix-build-restate-1.5.1.drv-0/restate-1.5.1-vendor/tokio-1.47.1/src/lib.rs:488:1
    |
488 | / compile_error!(
489 | |     "The `tokio_taskdump` feature is only currently supported on \
490 | | linux, on `aarch64`, `x86` and `x86_64`."
491 | | );
    | |_^
```
Is upstream explicit about not supporting darwin?
If so, please add
```nix
meta = {
  ...
  badPlatforms = [
    # error: The `tokio_taskdump` feature is only currently supported on linux, on `aarch64`, `x86` and `x86_64`.
    lib.systems.inspect.patterns.isDarwin
  ];
};
