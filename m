From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeformType: confusing error message with invalid submodule types
Date: Thu, 04 Sep 2025 09:47:59 +0000
Message-ID: <440105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440105
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using The follwing submodule:

type.submodule with any freeformType produces confusing error messages.
```nix
      {

        options.x = mkOption {
          type = types.submodule ({
            freeformType = (types.either types.str (types.int)); #<- any type leads to this problem
          }); 
        };

        config.x = "foo";  # <- mistake
        # config.x = { foo = "foo"; }; # <- correct value
      }
```
```sh
       error: A definition for option `x' is not of type `string or signed integer'. TypeError: Definition values:
       - In `<unknown-file>': "foo"
```
As observed, the definition value is a string
So the error message is simply wrong.

Problematic line:
```
          description =
            if description != null then
              description
            else
              let
                docsEval = base.extendModules { modules = [ noCheckForDocsModule ]; };
              in
              docsEval._module.freeformType.description or name;
```
We assume that people always creates attribute sets for modules.
However if a user accidentially violates (bug in users code) or  doesn't know about that assumption.
The error message is not helpfull.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440105
