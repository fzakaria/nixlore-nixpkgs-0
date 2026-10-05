From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 23:16:33 +0000
Message-ID: <570621.r5421771720@nixpkgs.nixlore.dev>
In-Reply-To: <570621@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#pullrequestreview-5421771720
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more small nits, then looks "good enough".

Optional wins:
- try inlining the `filterOrigArgs` logic into one of the existing functions like `makeOverridablePythonPackage` and saving the function call
- Do the `args ? disabled` _within_ `filterOrigArgs` and only call `disabledArgsToMetaProblems` if it's actually included as an attribute. Another function call saved.
