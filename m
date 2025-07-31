From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lisp-modules: set lisp attrs in passthru
Date: Thu, 31 Jul 2025 16:56:11 +0000
Message-ID: <429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429897
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @NixOS/lisp 

What do you think about adding the`pkgs`, `withPackages` etc. attributes within each packages' `passthru` instead of in `all-packages`?

It would make `(ecl.overrideAttrs { version = "20250731-trunk"; src = fetchzip { ... }; }).pkgs` work without having to re-wrap with `wrapLisp`. 

(Currently, `overrideAttrs` "loses" the `pkgs`, `withPackages` attrs added by `wrapLisp` to `abcl`, `ecl`, `ccl` etc. That can be surprising/unexpected, see: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2537065930)

On the aesthetic side, the assignments in `all-packages` don't stand out anymore. The passthru inside each CL isn't pretty, though, but see _PS_.

Maybe that's too much, but I also thoguth to add an attribute (`packageOverrides`) a'la `python3`/`lua` for e.g. `ecl.override { packageOverrides = (self: super: { ... }); }` (though one can use the existing `ecl.withOverrides (self: super: { ... })`). What do you think, does adding that reduces friction? (i.e. someone would expect such an `override` for a `pkgs`-kind of a package, but it isn't there currently).

If that works, I can do the remaining CLs and document it a bit.

_PS. The weird thing with `inherit` instead of just `wrapLisp { ... } // { updateScript = ... }` is because attribute *names* returned by something that uses `finalAttrs.finalPackage` cause an infinite recursion in the interpreter - only values are allowed like this._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429897
base-commit: ed56abd1a060ad8770108d86af0f9587d4fb9dc9
