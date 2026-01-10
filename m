From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:26:27 +0000
Message-ID: <478575.rc2678710664@nixpkgs.nixlore.dev>
In-Reply-To: <478575.r3646772267@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.r3646772267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678710664
X-GitHub-Login: MattSturgeon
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

I wonder if we can clean this up a little using a bash array?

Something like

```sh
patchelf_args=(
  --replace-needed libssl.so.10 libssl.so
  --replace-needed libssl.so.1.1 libssl.so
  --replace-needed libcrypto.so.10 libcrypto.so
  --replace-needed libcrypto.so.1.1 libcrypto.so
  --replace-needed libcrypt.so.1 libcrypt.so
  ${lib.optionalString stdenv.hostPlatform.isAarch "--replace-needed libxml2.so.2 libxml2.so"}
)
xargs patchelf "''${patchelf_args[@]}"
```

I guess that doesn't achieve much, other than avoiding the `\` EOL escapes.

My initial instinct was to use derivation args (and structuredAttrs) to do this in a nix list, but I don't think we can take advantage of derivationArgs in a hook.

For the record: this is fine. I'm just thinking out loud. 😅
