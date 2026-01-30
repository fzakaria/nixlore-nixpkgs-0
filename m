From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.89.0 -> 0.92.0
Date: Fri, 30 Jan 2026 22:40:49 +0000
Message-ID: <483705.rc2748263977@nixpkgs.nixlore.dev>
In-Reply-To: <483705.patch.cc4bd5f859cd@nixpkgs.nixlore.dev>
References: <483705@nixpkgs.nixlore.dev> <483705.patch.cc4bd5f859cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483705#discussion_r2748263977
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -14,26 +18,48 @@
> [...]
> +  ];
> +
> +  # NOTE: set LIBCLANG_PATH so bindgen can locate libclang, and adjust
> +  # warning-as-error flags to avoid known false positives (GCC's
> +  # stringop-overflow in BoringSSL's a_bitstr.cc) while keeping Clang's
> +  # character-conversion warning-as-error disabled.
> +  env = {
> +    LIBCLANG_PATH = "${libclang.lib}/lib";

```suggestion
    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
```
