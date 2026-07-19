From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Sun, 19 Jul 2026 08:54:38 +0000
Message-ID: <543446.c5015106999@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5015106999
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yethal home-manager provides [`programs.nushell.plugins`](https://github.com/nix-community/home-manager/blob/master/modules/programs/nushell.nix#L296) for configuration, so I thought t'd be nice if nixpkgs offered it as well. The approach they took was writing a plugin config file to `${cfg.configDir}/plugin.msgpackz`.

As far as existing wrappers, fish does have one, but it takes a different approach: [`pkgs/shells/fish/wrapper.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/fish/wrapper.nix):
```
lib.makeOverrideable (
  writeShellApplication {
    inherit runtimeInputs;
    name = "fish";
    text = ''
      ${fish}/bin/fish --init-command "
        set --prepend fish_complete_path ${lib.escapeShellArgs complPath}
        set --prepend fish_function_path ${lib.escapeShellArgs funcPath}
        set --local fish_conf_source_path ${lib.escapeShellArgs confPath}
        for c in \$fish_conf_source_path/*; source \$c; end
      " "$@"
    '';
  }
)
```

For zsh, there's home-manager's [`programs.zsh.plugins`](https://github.com/nix-community/home-manager/blob/master/modules/programs/zsh/plugins/oh-my-zsh.nix#L97) which modifies the config.

An alternative approach could be using a constructor like [`terraform`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/terraform/default.nix#L202):

```
  terraform_1 = mkTerraform {
    version = "1.15.8";
    hash = "sha256-FeXebcNl/npEkEyMvwzeMYTEsl9t8Iz+4lBHd/HzQHQ=";
    vendorHash = "sha256-l5n5PS2buGPvmx/U8vQeKk6BlZdJQQEujJxlPMTdg0k=";
    patches = [ ./provider-path-0_15.patch ];
    passthru = {
      inherit plugins;
      tests = { inherit terraform_plugins_test; };
    };
  };
  ```
