From: "yunhao94" <yunhao94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lilypond
Date: Sat, 07 Mar 2026 11:26:10 +0000
Message-ID: <475503.c4016286714@nixpkgs.nixlore.dev>
In-Reply-To: <475503@nixpkgs.nixlore.dev>
References: <475503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475503#issuecomment-4016286714
X-GitHub-Login: yunhao94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure error: 'smob_trampoline' is a private member of 'Smob_base<...>' occurs because LY_DECLARE_SMOB_PROC macros attempt to access smob_trampoline from the base class where it is marked as private.

This has been confirmed and fixed in FreeBSD (see [FreeBSD Bugzilla #293185](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=293185)). The fix involves changing the visibility of these trampoline methods from private to protected in lily/include/smobs.hh.

Here is a minimalist patch that should resolve the issue for Nixpkgs:
```diff
diff --git a/lily/include/smobs.hh b/lily/include/smobs.hh
--- a/lily/include/smobs.hh
+++ b/lily/include/smobs.hh
@@ -244,6 +244,7 @@ class Smob_base (private)
 #define LY_DECLARE_SMOB_PROC(PMF, REQ, OPT, VAR)                               \
   LY_DECLARE_STATIC_SMOB_PROC (smob_trampoline<PMF>, REQ, OPT, VAR)
 
+protected:
   // Template parameter packs could reduce repetition here; however,
   // they would allow parameter types other than SCM.  It turns out
   // that GUILE 1.8.8 cannot actually make callable structures with
@@ -272,6 +273,7 @@ class Smob_base (private)
     return (Super::unchecked_unsmob (self)->*pmf) (arg1, arg2, arg3);
   }
 
+private:
   static bool is_smob (SCM s)
   {
     return SCM_SMOB_PREDICATE (smob_tag (), s);
```
Alternatively, if you need to use LilyPond on macOS immediately, you can force it to build with GCC instead of the default Clang by adding this to your configuration:
```nix
pkgs.lilypond.override { stdenv = pkgs.gccStdenv; };
```
