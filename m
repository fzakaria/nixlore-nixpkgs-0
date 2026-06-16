From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.configobj: init
Date: Tue, 16 Jun 2026 08:05:18 +0000
Message-ID: <531952.rc3419070640@nixpkgs.nixlore.dev>
In-Reply-To: <531952.rc3418465357@nixpkgs.nixlore.dev>
References: <531952@nixpkgs.nixlore.dev> <531952.rc3418465357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531952#discussion_r3419070640
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/configobj/default.nix b/pkgs/pkgs-lib/formats/configobj/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    serializableValueWith
> +    ;
> +in
> +{
> +  format =
> +    { ... }:
> +    {
> +      type = serializableValueWith { typeName = "ConfigObj mapping"; };

I am using this file for testing:

```nix
{ pkgs ? import ./default.nix { } }:

let
  format = pkgs.formats.configobj { };

  pythonScript = pkgs.writeText "configobj-to-json.py" ''
    import json
    import sys
    from configobj import ConfigObj

    config = ConfigObj(sys.argv[1], interpolation=False, encoding="UTF8")
    print(json.dumps(config, ensure_ascii=False))
  '';

  settings = {
    foo = [
      "bar"
      { baz = true; }
      { list = [ 1 2 3 ]; }
      456
    ];
  };
in
pkgs.runCommandLocal "test-configobj-example"
  {
    nativeBuildInputs = [
      (pkgs.python3.withPackages (ps: [ ps.configobj ]))
    ];
    inherit pythonScript;
    configFile = format.generate "example.ini" settings;
    valuesJSON = pkgs.lib.toJSON settings;
  }
  ''
    mkdir -p "$out"

    cp "$configFile" "$out/example.ini"

    echo "Nix settings -> JSON output:"
    echo "$valuesJSON"

    echo "Nix settings -> ConfigObj output:"
    cat "$out/example.ini"

    echo "ConfigObj output -> JSON output:"
    python3 "$pythonScript" "$out/example.ini"
  ''
```

The result of this is:

```
❯ nix-build test-configobj.nix
this derivation will be built:
  /nix/store/l3yvp64ipgvhc7c4x3l6x2zl7ka6k6hj-test-configobj-example.drv
building '/nix/store/l3yvp64ipgvhc7c4x3l6x2zl7ka6k6hj-test-configobj-example.drv'...

Nix settings -> JSON output:
{"foo":["bar",{"baz":true},{"list":[1,2,3]},456]}

Nix settings -> ConfigObj output:
foo = bar, {'baz': True}, "{'list': [1, 2, 3]}", 456

ConfigObj output -> JSON output:
{"foo": ["bar", "{'baz': True}", "{'list': [1, 2, 3]}", "456"]}

/nix/store/dggvgavg57ay0rx5y3dfd0y965cympr8-test-configobj-example
```

At the end, we can notice that converting the value back to JSON is not equivalent to the conversion from Nix to JSON. Therefore, we need to adapt the allowed values (`type`).
