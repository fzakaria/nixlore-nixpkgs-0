From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 12 Oct 2026 13:16:14 +0000
Message-ID: <569770.rc4248436205@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4246720247@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4246720247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4248436205
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,239 @@
> [...]
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +      "aarch64-darwin"
> +    ];
> +    mainProgram = "opencode2";
> +    priority = 6;

For reference, the manual [documents](https://nixos.org/manual/nixpkgs/unstable/#var-meta-priority):
> **`meta.priority`:**  \
> The _priority_ of the package, used by `nix-env` to resolve file name conflicts between packages.

if we add a comment it should state why _this_ package needs an explicit priority, rather than documenting what `meta.priority` does in general.
