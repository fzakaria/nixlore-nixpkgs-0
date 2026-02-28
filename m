From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 4.3.3 -> 4.5.0.5
Date: Sat, 28 Feb 2026 17:44:00 +0000
Message-ID: <489172.rc2867698658@nixpkgs.nixlore.dev>
In-Reply-To: <489172.patch.4d8ee90ace0d@nixpkgs.nixlore.dev>
References: <489172@nixpkgs.nixlore.dev> <489172.patch.4d8ee90ace0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489172#discussion_r2867698658
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
> @@ -86,6 +88,20 @@ buildPythonApplication rec {
>      "tests/test_webui.py"
>    ];
>  
> +  disabledTests = [
> +    # Upstream bug: diskio plugin doesn't check if args is None before accessing attributes

The rationale comment for disabling the two `test_msg_curse_*` tests mentions an upstream diskio plugin `args is None` bug, but the disabled test names don’t obviously relate to disk I/O. To avoid future confusion, please either (a) update the comment to describe the actual failure these specific tests hit (incl. traceback snippet summary), or (b) disable the specific diskio-related tests that correspond to issue #3429 if those are the ones failing.
```suggestion
    # These curses UI message tests trigger initialization of all plugins, including diskio.
    # Due to upstream bug #3429, the diskio plugin crashes when args is None (e.g. AttributeError:
    # 'NoneType' object has no attribute ...), causing both tests to fail.
```
