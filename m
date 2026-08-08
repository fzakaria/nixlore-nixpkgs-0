From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.localthings: init at 0.20.0
Date: Sat, 08 Aug 2026 19:39:54 +0000
Message-ID: <550463.rc3741450917@nixpkgs.nixlore.dev>
In-Reply-To: <550463.patch.619de6ae7321@nixpkgs.nixlore.dev>
References: <550463@nixpkgs.nixlore.dev> <550463.patch.619de6ae7321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550463#discussion_r3741450917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smartthings-local/default.nix b/pkgs/development/python-modules/smartthings-local/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeCheckInputs = [
> +    git
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    # import can't find pyopenssl for some reason
> +    "test_smartthings_local_imports_without_mqtt_demo_present"

They seem to re-exec
```
python3.14-smartthings-local> >       assert result.returncode == 0, (
python3.14-smartthings-local>             f"smartthings_local failed to import without mqtt_demo/ present:\n"
python3.14-smartthings-local>             f"stdout: {result.stdout}\nstderr: {result.stderr}"
python3.14-smartthings-local>         )
python3.14-smartthings-local> E       AssertionError: smartthings_local failed to import without mqtt_demo/ present:
python3.14-smartthings-local> E         stdout:
python3.14-smartthings-local> E         stderr: Traceback (most recent call last):
python3.14-smartthings-local> E           File "<string>", line 2, in <module>
python3.14-smartthings-local> E             import smartthings_local.protocol.dtls_session
python3.14-smartthings-local> E           File "/build/pytest-of-nixbld/pytest-0/test_smartthings_local_imports0/smartthings_local/protocol/dtls_session.py", line 28, in <module>
python3.14-smartthings-local> E             from OpenSSL import SSL
python3.14-smartthings-local> E         ModuleNotFoundError: No module named 'OpenSSL'
python3.14-smartthings-local> E
python3.14-smartthings-local> E       assert 1 == 0
python3.14-smartthings-local> E        +  where 1 = CompletedProcess(args=['/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14', '-c', "import smar...ls_session.py", line 28, in <module>\n    from OpenSSL import SSL\nModuleNotFoundError: No module named \'OpenSSL\'\n').returncode
python3.14-smartthings-local>
python3.14-smartthings-local> tests/test_import_isolation.py:37: AssertionError
```
