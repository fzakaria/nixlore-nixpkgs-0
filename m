From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Mon, 26 Oct 2026 13:45:31 +0000
Message-ID: <578908.rc4377898301@nixpkgs.nixlore.dev>
In-Reply-To: <578908.rc4372132398@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev> <578908.rc4372132398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#discussion_r4377898301
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
> @@ -66,6 +67,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # The IPC test scripts put `#!/bin/bash` after the license header, so
> +    # ctest cannot execute them (exec format error).
> +    # https://github.com/oneapi-src/unified-memory-framework/pull/1618
> +    (fetchpatch {
> +      name = "move-shebangs-to-the-top.patch";
> +      url = "https://github.com/oneapi-src/unified-memory-framework/commit/3ab0bc195f72060555f154475ec3abe01d2ba742.patch";
> +      hash = "sha256-0+dgOFNmGrxXPWxtsc1mvzj0V8+eJhH2HkGooDcNdhs=";
> +    })

Merged now, https://github.com/oneapi-src/unified-memory-framework/commit/bf0dd864f972c75f85330b4222960c8e7c268c43 should now be a stable rev
