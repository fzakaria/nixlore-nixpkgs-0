From: "ssnoer" <ssnoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.run-nvim: init at 2.0.0
Date: Sun, 03 May 2026 14:26:25 +0000
Message-ID: <515800.rc3178250549@nixpkgs.nixlore.dev>
In-Reply-To: <515800.rc3178243014@nixpkgs.nixlore.dev>
References: <515800@nixpkgs.nixlore.dev> <515800.rc3178243014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515800#discussion_r3178250549
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3899,6 +3899,13 @@ assertNoAdditions {
>      };
>    });
>  
> +  run-nvim = super.run-nvim.overrideAttrs {
> +    dependencies = [
> +      self.telescope-nvim
> +      self.plenary-nvim

Earlier today, I tried not having plenary-nvim as a direct dependency and nixpkgs-review failed, saying it failed to include it plenary-async. The issue was solved when adding the dependency to overrides.nix

```
E5108: Lua: ...cope.nvim-scm-1-unstable-scm-1/lua/telescope/pickers.lua:5: module 'plenary.async' not found:
	no field package.preload['plenary.async']
	no file './plenary/async.lua'
	no file '/nix/store/q2cl8s59bm1nr316a0a8clvh7c8sdq6g-luajit-2.1.1741730670/share/luajit-2.1/plenary/async.lua'
	no file '/usr/local/share/lua/5.1/plenary/async.lua'
	no file '/usr/local/share/lua/5.1/plenary/async/init.lua'
	no file '/nix/store/q2cl8s59bm1nr316a0a8clvh7c8sdq6g-luajit-2.1.1741730670/share/lua/5.1/plenary/async.lua'
	no file '/nix/store/q2cl8s59bm1nr316a0a8clvh7c8sdq6g-luajit-2.1.1741730670/share/lua/5.1/plenary/async/init.lua'
	no file './plenary/async.so'
	no file '/usr/local/lib/lua/5.1/plenary/async.so'
	no file '/nix/store/q2cl8s59bm1nr316a0a8clvh7c8sdq6g-luajit-2.1.1741730670/lib/lua/5.1/plenary/async.so'
	no file '/usr/local/lib/lua/5.1/loadall.so'
	no file './plenary.so'
	no file '/usr/local/lib/lua/5.1/plenary.so'
	no file '/nix/store/q2cl8s59bm1nr316a0a8clvh7c8sdq6g-luajit-2.1.1741730670/lib/lua/5.1/plenary.so'
	no file '/usr/local/lib/lua/5.1/loadall.so'
stack traceback:
	[C]: in function 'require'
	...cope.nvim-scm-1-unstable-scm-1/lua/telescope/pickers.lua:5: in main chunk
	[C]: in function 'require'
	...060hgwdn8a6lcm7c-vimplugin-run.nvim-2.0.0/lua/run/ui.lua:1: in main chunk
	[C]: in function 'require'
	[string ":lua"]:1: in main chunk
```
