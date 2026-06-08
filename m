From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-require-check-hook: remove `$out` from `rtp`
Date: Mon, 08 Jun 2026 20:17:33 +0000
Message-ID: <529637.rc3376089480@nixpkgs.nixlore.dev>
In-Reply-To: <529637.rc3376053683@nixpkgs.nixlore.dev>
References: <529637@nixpkgs.nixlore.dev> <529637.rc3376053683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529637#discussion_r3376089480
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh

Could probably do with a test to ensure no dupes.
```nix
  nvim_require_check_rtp_no_duplicate = vimUtils.buildVimPlugin {
    pname = "neovim-require-check-rtp-no-duplicate-test";
    version = "0";
    src = runCommandLocal "neovim-require-check-rtp-no-duplicate-src" { } ''
      mkdir -p "$out/lua/require-check-rtp-dedup"
      cat > "$out/lua/require-check-rtp-dedup/init.lua" <<'EOF'
      local target = "lua/require-check-rtp-dedup/init.lua"
      local matches = vim.api.nvim_get_runtime_file(target, true)
      if #matches ~= 1 then
        error(
          ("expected plugin on runtimepath exactly once, found %d:\n%s"):format(
            #matches,
            table.concat(matches, "\n")
          )
        )
      end
      return {}
      EOF
    '';
  };
```
