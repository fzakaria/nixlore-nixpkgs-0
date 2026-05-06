From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] perlPackages.MathPari: fix Darwin callback ABI
Date: Wed, 06 May 2026 15:41:19 +0000
Message-ID: <517349.patch.5b6fe4a650cc@nixpkgs.nixlore.dev>
In-Reply-To: <517349@nixpkgs.nixlore.dev>
References: <517349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517349/commits/5b6fe4a650cc0b1521d6e199b267103d680c1ee2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../Math-Pari-darwin-callback-abi.patch       | 77 +++++++++++++++++++
 pkgs/top-level/perl-packages.nix              |  3 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/perl-modules/Math-Pari-darwin-callback-abi.patch

diff --git a/pkgs/development/perl-modules/Math-Pari-darwin-callback-abi.patch b/pkgs/development/perl-modules/Math-Pari-darwin-callback-abi.patch
new file mode 100644
index 000000000000..ff5fe4984dfb
--- /dev/null
+++ b/pkgs/development/perl-modules/Math-Pari-darwin-callback-abi.patch
@@ -0,0 +1,77 @@
+--- a/Pari.xs
++++ b/Pari.xs
+@@ -1518,21 +1518,63 @@
+ }
+ 
+ GEN
+-callPerlFunction(PerlFunctionArg1 long_ep, ...)
+-{
+-    GEN res;
++callPerlFunction_args(PerlFunctionArg1 long_ep, GEN *args)
++{
+     entree *ep = toEntreeP(long_ep);
+-    va_list args;
+     SV *cv = (SV*) ep->elt_CV;
+     int numargs = CV_NUMARGS_get(cv);
+-
+-    va_start(args, long_ep);
+-/*    warn("calling with numargs=%d", numargs); */
+-    res = callPerlFunction_va_list(G_SCALAR, numargs, cv, args);
+-/*    warn("ending call"); */
+-    va_end(args);
+-/*    warn("ended call"); */
++    GEN res;
++    int i;
++    dSP;
++    int count;
++    pari_sp oldavma = avma;
++    SV *oPariStack = PariStack;
++    SV *sv;
++
++    ENTER;
++    SAVETMPS;
++    SAVEINT(sentinel);
++    sentinel = avma;
++    PUSHMARK(sp);
++    EXTEND(sp, numargs + 1);
++    for (i = 0; i < numargs; i++)
++	PUSHs(pari2mortalsv(args[i], oldavma));
++    PUTBACK;
++    count = perl_call_sv(cv, G_SCALAR);
++
++    SPAGAIN;
++    if (count != 1)
++	croak("Perl function exported into PARI returns unexpected number %d of values (need 1)", count);
++
++    sv = SvREFCNT_inc(POPs);
++
++    PUTBACK;
++    FREETMPS;
++    LEAVE;
++
++    if (PariStack != oPariStack)
++	moveoffstack_newer_than(oPariStack);
++    res = sv2pari(sv);
++    res = myforcecopy(res);
++    SvREFCNT_dec(sv);
++
+     return res;
++}
++
++GEN
++callPerlFunction(PerlFunctionArg1 long_ep, GEN arg0, GEN arg1, GEN arg2, GEN arg3, GEN arg4, GEN arg5, GEN arg6, GEN arg7)
++{
++    GEN args[8];
++
++    args[0] = arg0;
++    args[1] = arg1;
++    args[2] = arg2;
++    args[3] = arg3;
++    args[4] = arg4;
++    args[5] = arg5;
++    args[6] = arg6;
++    args[7] = arg7;
++    return callPerlFunction_args(long_ep, args);
+ }
+ 
+ entree *
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 48de9517bc83..ec46a501bfa4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20938,6 +20938,9 @@ with self;
       url = "mirror://cpan/authors/id/I/IL/ILYAZ/modules/Math-Pari-2.030528.tar.gz";
       hash = "sha256-Z/dNIWxpY1qxxuo+J84ZdQqUorVgrnKIuy1s9xT85sg=";
     };
+    patches = lib.optionals stdenv.hostPlatform.isDarwin [
+      ../development/perl-modules/Math-Pari-darwin-callback-abi.patch
+    ];
     meta = {
       description = "Perl interface to PARI";
       license = with lib.licenses; [
