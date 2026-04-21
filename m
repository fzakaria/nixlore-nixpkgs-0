From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Tue, 21 Apr 2026 08:12:34 +0000
Message-ID: <510698.c4286939989@nixpkgs.nixlore.dev>
In-Reply-To: <510698@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#issuecomment-4286939989
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a demo of the pattern you were looking for, for package modules.

`example.nix`
```nix
let                                                                                                                                                                                                                                                                                           
  lib = import ./lib;                                                                                                                                                                                                                                                                         
  inherit (lib) mkOption types;

  conf = lib.evalModules {
    modules = [
      builtin
      userModule
    ];
  };

  builtin =
    { options, ... }:
    {
      options.args = mkOption {
        type = types.attrListWith {
          elemType = types.either types.str types.bool;
          asAttrs = true;
          # dubious default, might want to customize per attr
          mergeAttrValues = _name: vs: if lib.length vs == 1 then lib.head vs else vs;
        };
      };
      options.argv = mkOption {
      };
      config.argv = lib.concatLists (map (lib.cli.toCommandLineGNU { }) options.args.valueMeta.attrListValue);
    };

  userModule =
    { config, ... }:
    {
      options.extra = mkOption { };
      config = {
        # ad hoc argument access example
        extra = "something useful involving e.g. " + config.args.config-file;

        args.config-file = "foo.conf";
        args.verbose = true;
      };
    };
in
conf.config
```

`nix eval -f example.nix`
```nix
{
  args = {
    config-file = "foo.conf";
    verbose = true;
  };
  argv = [
    "--config-file=foo.conf"
    "--verbose"
  ];
  extra = "something useful involving e.g. foo.conf";
}
```
