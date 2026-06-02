From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diffview-plus-nvim: init at 0.34
Date: Tue, 02 Jun 2026 16:15:09 +0000
Message-ID: <524851.rc3342712688@nixpkgs.nixlore.dev>
In-Reply-To: <524851.rc3341150152@nixpkgs.nixlore.dev>
References: <524851@nixpkgs.nixlore.dev> <524851.rc3341150152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524851#discussion_r3342712688
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1366,6 +1366,51 @@ assertNoAdditions {
>      };
>    });
>  
> +  diffview-plus-nvim = super.diffview-plus-nvim.overrideAttrs (old: {
> +    dependencies = [ self.plenary-nvim ];
> +
> +    nvimSkipModules = [
> +      # https://github.com/sindrets/diffview.nvim/issues/498

Removing `vim.schedule` from that MRE gives the same error that we get in our check phase, so we probably should add that to our tests. This fixes all disabled modules

```patch
diff --git a/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh
index fcbec2d6afb4..3e2ce13c3311 100644
--- a/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh
+++ b/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh
@@ -76,7 +76,7 @@ run_require_checks() {
                 --cmd "set rtp+=$out,${deps// /,}" \
                 --cmd "set rtp+=$out,${nativeCheckInputs// /,}" \
                 --cmd "set rtp+=$out,${checkInputs// /,}" \
-                --cmd "lua require('$name')"; then
+                --cmd "lua vim.schedule(function() require('$name') end)"; then
                 check_passed=true
                 successful_modules+=("$name")
                 echo "Successfully required module: $name"
```
