From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Sun, 23 Aug 2026 21:27:46 +0000
Message-ID: <501444.rc3839643264@nixpkgs.nixlore.dev>
In-Reply-To: <501444.rc3833432596@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev> <501444.rc3833432596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#discussion_r3839643264
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastflix/package.nix b/pkgs/by-name/fa/fastflix/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # qtWrapperArgs only exists as a shell array, so it has to be appended here
> +  # rather than spliced into makeWrapperArgs (which __structuredAttrs turns
> +  # into a real array, suppressing word splitting and expansion).
> +  preFixup = ''
> +    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
> +  '';
> +
> +  # No tests in upstream

fair catch - that comment was stale, upstream grew a real suite. enabled it: **503 passed, 23 skipped, 1 deselected in ~10s**.

- `QT_QPA_PLATFORM=offscreen` lets the Qt widget tests run headless (upstream CI also runs without xvfb)
- `CI=true` is upstream's own switch that makes the real-encode integration tests in `tests/test_local_encode.py` skip themselves
- `test_version` is deselected: it needs network and asserts the code version is newer than the latest GitHub release, which can never hold on a tagged release

---

disclosure per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): drafted with Claude Code (claude-fable-5).
