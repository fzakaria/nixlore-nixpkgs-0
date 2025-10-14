From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "devShellTools.unstructuredDerivationInputEnv: Match passAsFile basename"
Date: Tue, 14 Oct 2025 15:08:45 +0000
Message-ID: <451929.c3402340120@nixpkgs.nixlore.dev>
In-Reply-To: <451929@nixpkgs.nixlore.dev>
References: <451929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451929#issuecomment-3402340120
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I gather Lix doesn't have that builtin. I did not expect that.
I'd prefer to deal with optional features like this through Nixpkgs `config`, i.e. make it conditional on `config.enableConvertHash or false` and then fail nicely on evaluators that don't support it. (I guess we don't want to resort to IFD)
That way we don't have the `builtins?${foo}` impurity, and no loss of functionality either.
It also aligns with other features including build features like ca-derivations.
