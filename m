From: "dhogenson" <dhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: init at 0.1.10
Date: Tue, 21 Jul 2026 16:32:01 +0000
Message-ID: <514273.rc3623908894@nixpkgs.nixlore.dev>
In-Reply-To: <514273.rc3623616747@nixpkgs.nixlore.dev>
References: <514273@nixpkgs.nixlore.dev> <514273.rc3623616747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514273#discussion_r3623908894
X-GitHub-Login: dhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obscura/package.nix b/pkgs/by-name/ob/obscura/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  # Tests SIGSEGV due to pre-built V8 library incompatibility in the sandbox

Thats a good point, and there is a reason for this. The 65 tests in obscura js each create a V8 isolate by initializing deno_core::JsRuntime::new(), which loads the pre-built librusty_v8 binary archive. This binary was compiled by Denolabs' CI and is sensitive to the sandbox environment, on x86_64 it crashes with a SIGSEGV, and on aarch64 we see heap corruption during GC (IsFreeSpaceOrFiller check failure). Basic CLI commands like --help or obscura fetch don't create a V8 isolate at all, or run in the unrestricted runtime environment, so they work fine.

The Deno package handles this by building V8 from source (V8_FROM_SOURCE=1), but that adds significant complexity. Should I run the pure Rust crates since those dont depend on V8?
