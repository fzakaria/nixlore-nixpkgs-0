From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Sun, 23 Aug 2026 21:27:44 +0000
Message-ID: <501444.rc3839643205@nixpkgs.nixlore.dev>
In-Reply-To: <501444.rc3833417246@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev> <501444.rc3833417246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#discussion_r3839643205
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsrip/default.nix b/pkgs/development/python-modules/pgsrip/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    "pytesseract"
> +    "setuptools"
> +    "trakit"
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # Tests require tesseract and sample files

turns out my comment was misleading, sorry - the 0.1.12 tag ships **no tests at all** (`scripts/test.sh` in the tag is just flake8 + mypy; the test suite on main postdates the release). the `tessdata_best` clone in the Dockerfile is runtime OCR data, not test fixtures - and it's a full clone of that repo, so way too big anyway.

reworded the comment and dropped the pytest machinery. once upstream tags a release that includes the tests, nixpkgs' `tesseract` (bundled traineddata) should cover them without downloading anything.

---

disclosure per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): drafted with Claude Code (claude-fable-5).
