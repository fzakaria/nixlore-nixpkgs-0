From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netwatch: init at 0.25.4
Date: Sun, 31 May 2026 10:32:05 +0000
Message-ID: <526280.rc3330059211@nixpkgs.nixlore.dev>
In-Reply-To: <526280.patch.7e6e6d9b4960@nixpkgs.nixlore.dev>
References: <526280@nixpkgs.nixlore.dev> <526280.patch.7e6e6d9b4960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526280#discussion_r3330059211
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netwatch/package.nix b/pkgs/by-name/ne/netwatch/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Real-time network diagnostics in your terminal.";
> +    homepage = "https://github.com/matthart1983/netwatch";
> +    changelog = "https://github.com/matthart1983/netwatch/releases/tag/v${finalAttrs.version}";

small nitpick
```suggestion
    changelog = "https://github.com/matthart1983/netwatch/releases/tag/${finalAttrs.src.tag}";
```
