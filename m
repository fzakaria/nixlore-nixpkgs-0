From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Sun, 23 Aug 2026 21:27:40 +0000
Message-ID: <501444.rc3839643047@nixpkgs.nixlore.dev>
In-Reply-To: <501444.rc3833401073@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev> <501444.rc3833401073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#discussion_r3839643047
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reusables/default.nix b/pkgs/development/python-modules/reusables/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [
> +    # Requires optional rarfile dependency

done - `rarfile` + `unar` in `nativeCheckInputs`, test re-enabled, 126/126 pass on py3.13 and py3.14.

two findings along the way:
- our `rarfile` 4.2 currently ships with **no working backend wired in**: the derivation substitutes `ALT_TOOL = "bsdtar"`, but 4.2 renamed that constant to `BSDTAR_TOOL`, so the old-style `--replace` silently no-ops and rarfile just searches PATH at runtime. I'll send a separate PR for that.
- bsdtar itself fails this test fixture with a CRC error, so the free extractor that actually works here is `unar`.

---

disclosure per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): drafted with Claude Code (claude-fable-5).
