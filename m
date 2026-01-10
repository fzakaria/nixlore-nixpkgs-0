From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:30:38 +0000
Message-ID: <478575.rc2678922014@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678710664@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678710664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678922014
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/extras/patch-shared-libs-hook.nix b/pkgs/applications/editors/jetbrains/builder/extras/patch-shared-libs-hook.nix
> @@ -0,0 +1,33 @@
> [...]
> +          $out/*/plugins/*/bin/*/linux/*/lib/python*/lib-dynload/* |
> +        xargs patchelf \
> +          --replace-needed libssl.so.10 libssl.so \
> +          --replace-needed libssl.so.1.1 libssl.so \
> +          --replace-needed libcrypto.so.10 libcrypto.so \
> +          --replace-needed libcrypto.so.1.1 libcrypto.so \
> +          --replace-needed libcrypt.so.1 libcrypt.so \
> +          ${lib.optionalString stdenv.hostPlatform.isAarch "--replace-needed libxml2.so.2 libxml2.so"}

Sounds good! I mostly didn't want to have too many places where subtle changes may break something, but if we end up splitting this PR I'll do this in the new PR. If not I'd still like to do this change in a follow-up PR along with other minor changes like that.
