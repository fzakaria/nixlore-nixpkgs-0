From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Sat, 30 Aug 2025 13:08:12 +0000
Message-ID: <438558.c3239254029@nixpkgs.nixlore.dev>
In-Reply-To: <438558@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#issuecomment-3239254029
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this fixes the issue.

But I don't understand why the value in the associated issue was considered "non-matching"?
Doesn't it `UserUMask = "0033";` match `str`?

https://github.com/NixOS/nixpkgs/blob/f8f76dc024047ea8392a95d4f8ec6aa2eb57cbe8/nixos/modules/services/printing/cups-pdf.nix#L43-L50


EDIT: I missed that the `attrsOf` was missing.
Actual fix for this module in #438619.

I'd prefer to merge the actual fix rather than hide the type error.... but I hope you agree that the error message is not intuitive to read.
