From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 01 Apr 2026 08:44:28 +0000
Message-ID: <504327.rc3020669801@nixpkgs.nixlore.dev>
In-Reply-To: <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
References: <504327@nixpkgs.nixlore.dev> <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327#discussion_r3020669801
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,94 +1,206 @@
> [...]
> -  openssl,
> -  yubico-piv-tool,
> -  yubikey-manager,
> +  installShellFiles,
> +  pcsclite,
> +  pkg-config,
> +  ccid,
> +  vsmartcard-vpcd,

`ccid` and `vsmartcard-vpcd` are declared as function parameters but the body uses `pkgs.ccid` / `pkgs.vsmartcard-vpcd` instead, leaving these inputs unused. Consider either using the passed-in arguments (for consistency/overrides) or removing them from the argument list to avoid confusion.
```suggestion

```
