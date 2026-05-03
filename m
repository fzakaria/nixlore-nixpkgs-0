From: "ssnoer" <ssnoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.run-nvim: init at 2.0.0
Date: Sun, 03 May 2026 14:35:48 +0000
Message-ID: <515800.rc3178261842@nixpkgs.nixlore.dev>
In-Reply-To: <515800.rc3178243014@nixpkgs.nixlore.dev>
References: <515800@nixpkgs.nixlore.dev> <515800.rc3178243014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515800#discussion_r3178261842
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

I made a local commit without the dependency on plenary, and ran `nixpkgs-review rev HEAD`. 

It failed with to build the plugin with log (uploaded to GitHub): [vimPlugins.run-nvim-x86_64-linux.log](https://github.com/user-attachments/files/27319321/vimPlugins.run-nvim-x86_64-linux.log)
