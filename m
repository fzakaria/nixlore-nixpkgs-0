From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] static-server: 1.2.1 -> 1.4.0
Date: Sun, 20 Sep 2026 15:12:05 +0000
Message-ID: <564931.rc4057263647@nixpkgs.nixlore.dev>
In-Reply-To: <564931.rc4057226612@nixpkgs.nixlore.dev>
References: <564931@nixpkgs.nixlore.dev> <564931.rc4057226612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564931#discussion_r4057263647
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/static-server/package.nix b/pkgs/by-name/st/static-server/package.nix
> @@ -27,6 +27,8 @@ buildGoModule (finalAttrs: {
>      (replaceVars ./version.patch {
>        inherit (finalAttrs) version;
>      })
> +    # the certificate bundled with the tests expired in 2025
> +    ./regenerate-test-cert.patch

Done, thanks. The certificate is now generated in `preCheck` (`openssl` added to `nativeCheckInputs`) and `regenerate-test-cert.patch` is dropped: e96945f76. `nix-build -A static-server` passes `checkPhase`.
