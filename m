From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Wed, 25 Feb 2026 19:50:43 +0000
Message-ID: <463029.rc2855086032@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2854893982@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2854893982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2855086032
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
> @@ -183,6 +184,7 @@ def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
>          else:
>              return CompletedProcess([], 0)
>  
> +    mock_popen.return_value = Mock()

seems needed
```
nixos_rebuild/__init__.py:360: in execute
    services.build_and_activate_system(
nixos_rebuild/services.py:337: in build_and_activate_system
    _activate_system(
nixos_rebuild/services.py:237: in _activate_system
    nix.switch_to_configuration(
nixos_rebuild/nix.py:766: in switch_to_configuration
    _run_action_with_systemd(
nixos_rebuild/nix.py:710: in _run_action_with_systemd
    journalctl = run_wrapper_bg(
nixos_rebuild/process.py:226: in run_wrapper_bg
    if r.stdin and process_input:
       ^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _>

self = <NonCallableMagicMock name='Popen()' spec='Popen' id='140737323136>
name = 'stdin'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
            raise AttributeError(name)
        elif self._mock_methods is not None:
            if name not in self._mock_methods or name in _all_magics:
>               raise AttributeError("Mock object has no attribute %r" % >
E               AttributeError: Mock object has no attribute 'stdin'
```
