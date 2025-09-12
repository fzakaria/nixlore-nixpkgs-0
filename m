From: "quickdudley" <quickdudley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbcl.withPackages: error from all standard methods to change ASDF search path
Date: Fri, 12 Sep 2025 10:43:55 +0000
Message-ID: <441912.c3284772130@nixpkgs.nixlore.dev>
In-Reply-To: <441912@nixpkgs.nixlore.dev>
References: <441912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441912#issuecomment-3284772130
X-GitHub-Login: quickdudley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I found if I was using the `withPackages` wrapper then having `CL_SOURCE_REGISTRY` set at all would trigger the error described above when calling `asdf:load-system` regardless of what was actually in the environment variable or which system I was trying to load. I did find a workaround which was to use the `sbcl` or `ecl` package directly rather than using `withPackages` and adding something like this to my `mkShell` args:

```
shellHook = let
  recurseLispPkgs = let
    step = seen: next: let
      unseen = builtins.filter (e: !builtins.elem e seen) next;
    in if unseen == []
      then seen
      else step (seen ++ unseen) (lib.flatten (map (e: e.lispLibs or [ ]) unseen));
  in step [];
in ''
  export CL_SOURCE_REGISTRY=${
    lib.concatStringsSep ":" (map (p: "${p}/") (recurseLispLibs lispLibs) ++ [ "$PWD/" ])
  }
'';
```
