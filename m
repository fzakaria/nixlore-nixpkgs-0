From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 12:08:58 +0000
Message-ID: <463804.c3566660406@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566660406
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically on line 8474 of vecteur.cc:
```
vector<longlong> buffer(cmax); // cmax = 3
int col=pivots[k].second; // 2
int C=col+1;
-> longlong * ptr= &buffer[C],*ptrend=&buffer[0]+cmax-4; // buffer[3] OOB
```
Variable dump:
```
(std::vector<std::vector<int> > &) N = size=5: {
  [0] = size=3 {
    [0] = 1
    [1] = -33790343
    [2] = 158084839
  }
  [1] = size=3 {
    [0] = 0
    [1] = 1
    [2] = -207811650
  }
  [2] = size=3 {
    [0] = 0
    [1] = 0
    [2] = 1
  }
  [3] = size=0 {}
  [4] = size=0 {}
}
(int) l = 0
(int) lmax = <variable not available>
(int) c = 0
(int) cmax = <variable not available>
(int) modulo = <variable not available>
(std::vector<std::pair<int, int> >) pivots = size=1 {
  [0] = (first = 2, second = 2)
}
(std::vector<long long>) buffer = size=3 {
  [0] = 0
  [1] = 1
  [2] = 0
}
(longlong) modulo2 = <variable not available>
(bool) convertpos = <optimized out>
```
Backtrace:
```
* thread #16, stop reason = EXC_BREAKPOINT (code=1, subcode=0x104bdc684)
  * frame #0: 0x0000000104bdc684 libgiac.0.dylib`giac::smallmodrref_upper(N=size=5, l=0, lmax=<unavailable>, c=0, cmax=<unavailable>, modulo=<unavailable>) at vecteur.cc:0 [opt]
    frame #1: 0x0000000104c2cc70 libgiac.0.dylib`giac::mker(res=size=5, v=size=0, modulo=429396733) at vecteur.cc:15665:5 [opt]
    frame #2: 0x0000000104c2d640 libgiac.0.dylib`giac::mker(a=0x000000016e061f80, v=0x000000016e061c88, algorithm=1, contextptr=0x000000016d832790) at vecteur.cc:15726:11 [opt]
    frame #3: 0x0000000104bfcfb4 libgiac.0.dylib`giac::mker(giac::dbgprint_vector<giac::gen> const&, giac::context const*) [inlined] giac::mker(a=<unavailable>, v=0x000000016e061c88, contextptr=0x000000016d832790) at vecteur.cc:15774:12 [opt]
    frame #4: 0x0000000104bfcfa4 libgiac.0.dylib`giac::mker(a=<unavailable>, contextptr=0x000000016d832790) at vecteur.cc:15779:10 [opt]
    frame #5: 0x00000001045165b4 libgiac.0.dylib`giac::algnum_rewritable(E_=<unavailable>, syst=0x000000016e062228, vars=0x000000016e062208, v=0x000000016e0621e8, varapprox=0x000000016e0621c8, nums=0x000000016e062188, diffpmin=0x000000016e06210c, pminv=0x000000016e0621a8, pmin=0x000000016e062114, var=0x000000016e06211c, ext=0x000000016e0620f4, extapprox=0x000000016e0620ec, sep=0x000000016e062124, rootofallowed=false, ckdeg2=true, extpar=0x000000016e06212c, e=0x000000016e062318, contextptr=0x000000016d832790) at sym2poly.cc:4391:17 [opt]
    frame #6: 0x00000001045233dc libgiac.0.dylib`giac::algnum_normal(e=0x000000016e062318, contextptr=0x000000016d832790) at sym2poly.cc:5275:10 [opt]
    frame #7: 0x00000001045242d4 libgiac.0.dylib`giac::recursive_normal(e=0x0000600001002148, distribute_div=true, contextptr=0x000000016d832790) at sym2poly.cc:5429:9 [opt]
    frame #8: 0x0000000104526354 libgiac.0.dylib`giac::recursive_normal(e=<unavailable>, contextptr=<unavailable>) at sym2poly.cc:5536:9 [opt]
    frame #9: 0x0000000105163a4c libgiac.0.dylib`giac::apply(e=0x000000016e062818, f=(libgiac.0.dylib`giac::recursive_normal(giac::gen const&, giac::context const*) at sym2poly.cc:5534), contextptr=0x000000016d832790) at unary.cc:284:15 [opt]
    frame #10: 0x0000000104c24868 libgiac.0.dylib`giac::egv(m0=0x00006000010096e8, p=0x000000016e062b48, d=<unavailable>, contextptr=0x000000016d832790, jordan=true, rational_jordan_form=false, eigenvalues_only=false) at vecteur.cc:15314:5 [opt]
    frame #11: 0x0000000104c2aa00 libgiac.0.dylib`giac::mjordan(e=<unavailable>, rational_jordan=<unavailable>, contextptr=0x000000016d832790) at vecteur.cc:15530:10 [opt]
    frame #12: 0x0000000104c2af34 libgiac.0.dylib`giac::jordan(a=<unavailable>, rational_jordan=false, contextptr=0x000000016d832790) at vecteur.cc:15548:15 [opt]
    frame #13: 0x0000000104c2b1f0 libgiac.0.dylib`giac::_jordan(a=0x000000016e062c50, contextptr=0x000000016d832790) at vecteur.cc:15561:13 [opt]
    frame #14: 0x00000001048c7740 libgiac.0.dylib`giac::symbolic::eval(this=<unavailable>, level=25, contextptr=0x000000016d832790) const at symbolic.cc:1521:11 [opt]
    frame #15: 0x0000000105213858 libgiac.0.dylib`giac::gen::in_eval(this=0x000000016e062f18, level=25, evaled=0x000000016e062d60, contextptr=0x000000016d832790) const at gen.cc:2430:17 [opt]
    frame #16: 0x0000000104f47894 libgiac.0.dylib`giac::protectevalorevalf(giac::gen const&, int, bool, giac::context const*) [inlined] giac::gen::eval(this=0x000000016e062f18, level=25, contextptr=0x000000016d832790) const at gen.h:809:11 [opt]
    frame #17: 0x0000000104f47878 libgiac.0.dylib`giac::protectevalorevalf(g=0x000000016e062f18, level=25, approx=<unavailable>, contextptr=0x000000016d832790) at prog.cc:10289:46 [opt]
    frame #18: 0x0000000104ee0be0 libgiac.0.dylib`giac::protecteval(g=<unavailable>, level=<unavailable>, contextptr=<unavailable>) at prog.cc:10310:12 [opt] [artificial]
    frame #19: 0x0000000104cebc4c libgiac.0.dylib`giac::in_thread_eval(arg=0x0000600002f023b8) at global.cc:5955:9 [opt]
    frame #20: 0x00000001946abc0c libsystem_pthread.dylib`_pthread_start + 136
```
Unfortunately I don't have an intuition as to whether `cmax` is not conservative enough or whether `pivots` is somehow off, but I hope this can be helpful in debugging the issue further. lmk if there are more details I can provide.
