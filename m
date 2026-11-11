From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Wed, 11 Nov 2026 16:57:15 +0000
Message-ID: <586468.rc4540790725@nixpkgs.nixlore.dev>
In-Reply-To: <586468.rc4534528865@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev> <586468.rc4534528865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#discussion_r4540790725
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -1,37 +1,30 @@
> [...]
> +    hash = "sha256-APY9x7BHehN/ipwfLhTbgISk0Yenbz/sbCVnh1wyuTI=";
>    };
>  
>    build-system = [ setuptools ];
>  
>    nativeCheckInputs = [ jsonschema ];
>  
> -  checkPhase = ''

According to the nixpkgs manual:

> In the installCheck phase, ${python.interpreter} -m pytest is run.
> 
> By default tests are run because doCheck = true. Test dependencies, like e.g. the test runner, should be added to nativeCheckInputs.

in mk-python-derivation:

```nix
 # Python packages don't have a checkPhase, only an installCheckPhase
 doCheck = false;
 doInstallCheck = attrs.doCheck or true;
 nativeInstallCheckInputs = nativeCheckInputs ++ attrs.nativeInstallCheckInputs or [ ];
 installCheckInputs = checkInputs ++ attrs.installCheckInputs or [ ];

 # If given use the specified checkPhase, otherwise use the setup hook.
 # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
 ${if attrs ? checkPhase then "installCheckPhase" else null} = attrs.checkPhase;
```

and pytest can run the unittest based tests robotframework uses
see: https://docs.pytest.org/en/stable/how-to/unittest.html

---

But it appears this isn't actually the case. I should've checked the build logs:

```
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
```

A few of the unittests are also incompatible with pytest as well (I've just discovered the `pytestCheckHook`).

I'll add `installCheckPhase` and rename `nativeCheckInputs` to `nativeInstallCheckInputs`.
Since that seems to be the long-term preferred naming.

`installCheckPhase` will be as it was before `${python.interpreter} utest/run.py`


As I'm writing this I have also realised that the pypi source doesn't contain the tests, so I'll be reverting that change too
