From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fixed to support darwin
Date: Tue, 19 May 2026 20:39:42 +0000
Message-ID: <521756.rc3269480119@nixpkgs.nixlore.dev>
In-Reply-To: <521756.patch.62b227cea0f3@nixpkgs.nixlore.dev>
References: <521756@nixpkgs.nixlore.dev> <521756.patch.62b227cea0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521756#discussion_r3269480119
X-GitHub-Login: rnhmjoj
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

Is this really necessary? because it's a lot harder to read.
