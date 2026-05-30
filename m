From: "chessai-ar" <chessai-ar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add utils to manipulate efi variables
Date: Sat, 30 May 2026 16:39:12 +0000
Message-ID: <456099.rc3329017575@nixpkgs.nixlore.dev>
In-Reply-To: <456099.rc3329010528@nixpkgs.nixlore.dev>
References: <456099@nixpkgs.nixlore.dev> <456099.rc3329010528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456099#discussion_r3329017575
X-GitHub-Login: chessai-ar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/efi.py b/nixos/lib/test-driver/src/test_driver/efi.py
> @@ -0,0 +1,236 @@
> [...]
> +    class Flags:
> +        NON_VOLATILE = 0x1
> +        BOOTSERVICE_ACCESS = 0x2
> +        RUNTIME_ACCESS = 0x4
> +        TIME_BASED_AUTHENTICATED_WRITE_ACCESS = 0x20
> +
> +    class State:
> +        VAR_HEADER_VALID_ONLY = 0x7F ^ 0xFF

maybe it would just make more sense to have a comment that EFI stores "valid" as inverted bits because flash erases to all ones, and that's the reason for XOR with 0xFF.
