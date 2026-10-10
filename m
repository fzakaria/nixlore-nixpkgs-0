From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cable_modem_monitor: 3.14.0-beta.21 -> 3.14.1
Date: Sat, 10 Oct 2026 16:00:11 +0000
Message-ID: <571759.rc4238245775@nixpkgs.nixlore.dev>
In-Reply-To: <571759.rc4237560678@nixpkgs.nixlore.dev>
References: <571759@nixpkgs.nixlore.dev> <571759.rc4237560678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571759#discussion_r4238245775
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix b/pkgs/servers/home-assistant/custom-components/cable_modem_monitor/package.nix
> @@ -82,11 +87,15 @@ buildHomeAssistantComponent rec {
> [...]
>      pytestCheckHook
>      pytest-homeassistant-custom-component
>    ];
>  
> -  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
> +  disabledTestPaths = [
> +    # test using `git rev-parse` requires .git
> +    "tests/lib/test_check_markdown_links.py::test_repo_markdown_links_all_resolve"

There's several other tests that use `git` as well:
```py
       > =========================== short test summary info ============================
       > FAILED tests/lib/test_check_auto_close_keywords.py::test_commits_are_parsed_with_subject_and_body - FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > FAILED tests/lib/test_check_auto_close_keywords.py::test_multiple_commits_are_all_returned - FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > FAILED tests/lib/test_check_auto_close_keywords.py::test_no_commits_since_base_is_empty - FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > FAILED tests/lib/test_check_auto_close_keywords.py::test_resolve_base_falls_back_to_main - FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > FAILED tests/lib/test_check_auto_close_keywords.py::test_resolve_base_exits_on_an_unknown_ref - FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > FAILED tests/lib/test_check_auto_close_keywords.py::test_gate_fails_on_an_auto_close_body - FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > FAILED tests/lib/test_check_auto_close_keywords.py::test_gate_passes_on_a_safe_body - FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > FAILED tests/lib/test_check_auto_close_keywords.py::test_gate_scans_the_subject_line_too - FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > FAILED tests/lib/test_check_auto_close_keywords.py::test_gate_reports_every_offending_commit - FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > ========== 9 failed, 1212 passed, 1 deselected, 8 warnings in 11.69s ===========
```
