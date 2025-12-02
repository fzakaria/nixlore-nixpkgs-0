From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timr-tui: init at 1.6.1
Date: Tue, 02 Dec 2025 11:11:25 +0000
Message-ID: <467073.c3601490151@nixpkgs.nixlore.dev>
In-Reply-To: <467073@nixpkgs.nixlore.dev>
References: <467073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467073#issuecomment-3601490151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the nixpkgs-review! The Darwin failures seem to be caused by clang trying to write its module cache under `/homeless-shelter/.cache/clang`, which isn’t writable in the sandbox. I’ve seen other packages work around this by setting `HOME`, `XDG_CACHE_HOME`, or `CLANG_MODULE_CACHE_PATH` to `$TMPDIR` in a `preBuild` hook. I’ll try adding that and retest on Darwin. Is such a workaround considered acceptable upstream?

You can simply add `writableTmpDirAsHomeHook` to `nativeCheckInputs`.
