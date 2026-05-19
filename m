From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fixed to support darwin
Date: Tue, 19 May 2026 20:50:24 +0000
Message-ID: <521756.rc3269537524@nixpkgs.nixlore.dev>
In-Reply-To: <521756.rc3269480119@nixpkgs.nixlore.dev>
References: <521756@nixpkgs.nixlore.dev> <521756.rc3269480119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521756#discussion_r3269537524
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -45,29 +51,34 @@ rustPlatform.buildRustPackage {
> [...]
>      # Force vek to build in unstable mode
> -    cat <<'EOF' | tee "$cargoDepsCopy"/*/vek-*/build.rs
> -    fn main() {
> -      println!("cargo:rustc-check-cfg=cfg(nightly)");
> -      println!("cargo:rustc-cfg=nightly");
> -    }
> -    EOF
> +    printf 'fn main() {\n  println!("cargo:rustc-check-cfg=cfg(nightly)");\n  println!("cargo:rustc-cfg=nightly");\n}\n' \

Are we okay with having this as a global configuration? I.E `CARGO_BUILD_RUSTFLAGS = "--cfg nightly --check-cfg=cfg(nightly)";`? Because I just dislike heredocs (brittle).
