From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: 2025.6.1 -> 2026.8.1
Date: Wed, 30 Sep 2026 02:23:37 +0000
Message-ID: <548416.rc4140224548@nixpkgs.nixlore.dev>
In-Reply-To: <548416.patch.9d6bef0869b6@nixpkgs.nixlore.dev>
References: <548416@nixpkgs.nixlore.dev> <548416.patch.9d6bef0869b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548416#discussion_r4140224548
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix

```suggestion
  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
  env.YAAK_CLI_NO_UPDATE_CHECK = "1";
  # sqlite-wasm-rs compiles sqlite3.c to wasm at build time and requires a
  # Clang with WebAssembly support. Use the unwrapped compiler to avoid Nix's
  # hardening flags, which are not supported by the wasm32 target
  env.CC_wasm32_unknown_unknown = "${llvmPackages.clang.cc}/bin/clang";
```
