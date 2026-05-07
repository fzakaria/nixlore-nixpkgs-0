From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.0.0
Date: Thu, 07 May 2026 06:53:32 +0000
Message-ID: <517564.rc3199449332@nixpkgs.nixlore.dev>
In-Reply-To: <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
References: <517564@nixpkgs.nixlore.dev> <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517564#discussion_r3199449332
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  meta = {
> +    description = "A Minecraft launcher from SJTU Minecraft Club";
> +    homepage = "https://mc.sjtu.cn/sjmcl";
> +    changelog = "https://github.com/UNIkeEN/SJMCL/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ mx6436 ];
> +    mainProgram = "SJMCL";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

For Tauri apps, nixpkgs commonly sets `meta.platforms` by inheriting from `cargo-tauri.hook.meta` (keeps platforms in sync with what the hook supports). Using a hardcoded `linux ++ darwin` here can become stale; consider switching to `inherit (cargo-tauri.hook.meta) platforms` (and/or limiting to the platforms you actually support/test).
