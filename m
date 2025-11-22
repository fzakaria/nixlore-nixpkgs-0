From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 13:56:20 +0000
Message-ID: <463804.c3566733067@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566733067
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stacktrace below seems to imply `if (fullreduction || rref_or_det_or_lu<1){ // not LU decomp` (vecteur.cc:9052) uses an uninitialized variable in Clang:
```
0>> A:=companion((x^3-2)^2,x) ;
[[0,0,0,0,0,-4],[1,0,0,0,0,0],[0,1,0,0,0,0],[0,0,1,0,0,4],[0,0,0,1,0,0],[0,0,0,0,1,0]]
// Time 0.3
1>> jordan(A);
==63991== Thread 2:
==63991== Conditional jump or move depends on uninitialised value(s)
==63991==    at 0x52E231D: giac::LLsmallmodrref(std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, int, int, int, int, giac::dbgprint_vector<giac::gen>&, std::vector<int, std::allocator<int> >&, std::vector<int, std::allocator<int> >&, long long&, int, int, int, int, int) (vecteur.cc:9052)
==63991==    by 0x52E532B: giac::smallmodrref(int, std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, giac::dbgprint_vector<giac::gen>&, std::vector<int, std::allocator<int> >&, std::vector<int, std::allocator<int> >&, long long&, int, int, int, int, int, int, int, int, bool, giac::smallmodrref_temp_t*, bool, int) (vecteur.cc:9432)
==63991==    by 0x533C16C: giac::mker(std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, int) (vecteur.cc:15662)
==63991==    by 0x533CD45: giac::mker(giac::dbgprint_vector<giac::gen> const&, giac::dbgprint_vector<giac::gen>&, int, giac::context const*) (vecteur.cc:15726)
==63991==    by 0x53042BA: mker (vecteur.cc:15774)
==63991==    by 0x53042BA: giac::mker(giac::dbgprint_vector<giac::gen> const&, giac::context const*) (???:15779)
==63991==    by 0x4B5BB56: giac::algnum_rewritable(giac::gen const&, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen> const&, giac::dbgprint_vector<giac::gen> const&, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen> const&, giac::gen const&, giac::dbgprint_vector<giac::gen> const&, giac::gen const&, giac::gen const&, giac::gen const&, giac::gen const&, giac::gen const&, bool, bool, giac::ext_param_t&, giac::gen&, giac::context const*) (sym2poly.cc:4391)
==63991==    by 0x4B6AD1D: giac::algnum_normal(giac::gen&, giac::context const*) (sym2poly.cc:5275)
==63991==    by 0x4B6C0B7: giac::recursive_normal(giac::gen const&, bool, giac::context const*) (sym2poly.cc:5429)
==63991==    by 0x4B6E75A: giac::recursive_normal(giac::gen const&, giac::context const*) (sym2poly.cc:5536)
==63991==    by 0x58CF958: giac::apply(giac::gen const&, giac::gen (*)(giac::gen const&, giac::context const*), giac::context const*) (unary.cc:284)
==63991==    by 0x533236D: giac::egv(giac::dbgprint_vector<giac::gen> const&, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen>&, giac::context const*, bool, bool, bool) (vecteur.cc:15314)
==63991==    by 0x5339B6E: giac::mjordan(giac::dbgprint_vector<giac::gen> const&, bool, giac::context const*) (vecteur.cc:15530)
==63991== 
Root of x^3-2
==63991== Conditional jump or move depends on uninitialised value(s)
==63991==    at 0x52E231D: giac::LLsmallmodrref(std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, int, int, int, int, giac::dbgprint_vector<giac::gen>&, std::vector<int, std::allocator<int> >&, std::vector<int, std::allocator<int> >&, long long&, int, int, int, int, int) (vecteur.cc:9052)
==63991==    by 0x52E532B: giac::smallmodrref(int, std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, giac::dbgprint_vector<giac::gen>&, std::vector<int, std::allocator<int> >&, std::vector<int, std::allocator<int> >&, long long&, int, int, int, int, int, int, int, int, bool, giac::smallmodrref_temp_t*, bool, int) (vecteur.cc:9432)
==63991==    by 0x533C16C: giac::mker(std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, int) (vecteur.cc:15662)
==63991==    by 0x578F448: bool giac::rur_minpoly<giac::tdeg_t11, int, long long>(giac::vectpolymod<giac::tdeg_t11, int> const&, giac::polymod<giac::tdeg_t11, int> const&, giac::polymod<giac::tdeg_t11, int> const&, int, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen>&) (cocoa.cc:16108)
==63991==    by 0x57C84DC: bool giac::rur_separate<giac::tdeg_t11, int, long long>(giac::vectpolymod<giac::tdeg_t11, int>&, giac::polymod<giac::tdeg_t11, int>&, int, giac::polymod<giac::tdeg_t11, int>&, std::vector<int, std::allocator<int> >*, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen>&, int) (cocoa.cc:16283)
==63991==    by 0x57910FA: bool giac::rur_compute<giac::tdeg_t11>(giac::vectpolymod<giac::tdeg_t11, int>&, giac::polymod<giac::tdeg_t11, int>&, giac::polymod<giac::tdeg_t11, int>&, int, giac::polymod<giac::tdeg_t11, int>&, std::vector<int, std::allocator<int> >*, giac::vectpolymod<giac::tdeg_t11, int>&) (cocoa.cc:16480)
==63991==    by 0x5781665: int giac::in_mod_gbasis<giac::tdeg_t11, int, long long>(giac::vectpoly8<giac::tdeg_t11>&, bool, bool, int&, giac::context const*, giac::gbasis_param_t, int, std::vector<giac::vectpoly8<giac::tdeg_t11>, std::allocator<giac::vectpoly8<giac::tdeg_t11> > >*) (cocoa.cc:17459)
==63991==    by 0x57023EB: bool giac::mod_gbasis<giac::tdeg_t11, int, long long>(giac::vectpoly8<giac::tdeg_t11>&, bool, bool, int&, giac::context const*, giac::gbasis_param_t, std::vector<giac::vectpoly8<giac::tdeg_t11>, std::allocator<giac::vectpoly8<giac::tdeg_t11> > >*) (cocoa.cc:18134)
==63991==    by 0x56EF262: giac::gbasis8(giac::vectpoly const&, giac::order_t&, giac::vectpoly&, giac::environment*, bool, bool, int&, giac::context const*, giac::gbasis_param_t, std::vector<giac::vectpoly, std::allocator<giac::vectpoly> >*) (cocoa.cc:19955)
==63991==    by 0x50DCEBC: giac::giac_gbasis(giac::vectpoly&, giac::gen const&, giac::environment*, int, int&, giac::context const*, giac::gbasis_param_t, std::vector<giac::vectpoly, std::allocator<giac::vectpoly> >*) (solve.cc:7606)
==63991==    by 0x50DC655: giac::gbasis(giac::vectpoly const&, giac::gen const&, bool, int, giac::environment*, int&, giac::context const*, giac::gbasis_param_t, std::vector<giac::vectpoly, std::allocator<giac::vectpoly> >*) (solve.cc:7752)
==63991==    by 0x50CECED: giac::_gbasis(giac::gen const&, giac::context const*) (solve.cc:9225)
==63991== 
==63991== Conditional jump or move depends on uninitialised value(s)
==63991==    at 0x52E5984: giac::smallmodrref(int, std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, giac::dbgprint_vector<giac::gen>&, std::vector<int, std::allocator<int> >&, std::vector<int, std::allocator<int> >&, long long&, int, int, int, int, int, int, int, int, bool, giac::smallmodrref_temp_t*, bool, int) (vecteur.cc:9494)
==63991==    by 0x533C16C: giac::mker(std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, int) (vecteur.cc:15662)
==63991==    by 0x578F448: bool giac::rur_minpoly<giac::tdeg_t11, int, long long>(giac::vectpolymod<giac::tdeg_t11, int> const&, giac::polymod<giac::tdeg_t11, int> const&, giac::polymod<giac::tdeg_t11, int> const&, int, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen>&) (cocoa.cc:16108)
==63991==    by 0x57C84DC: bool giac::rur_separate<giac::tdeg_t11, int, long long>(giac::vectpolymod<giac::tdeg_t11, int>&, giac::polymod<giac::tdeg_t11, int>&, int, giac::polymod<giac::tdeg_t11, int>&, std::vector<int, std::allocator<int> >*, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen>&, int) (cocoa.cc:16283)
==63991==    by 0x57910FA: bool giac::rur_compute<giac::tdeg_t11>(giac::vectpolymod<giac::tdeg_t11, int>&, giac::polymod<giac::tdeg_t11, int>&, giac::polymod<giac::tdeg_t11, int>&, int, giac::polymod<giac::tdeg_t11, int>&, std::vector<int, std::allocator<int> >*, giac::vectpolymod<giac::tdeg_t11, int>&) (cocoa.cc:16480)
==63991==    by 0x5781665: int giac::in_mod_gbasis<giac::tdeg_t11, int, long long>(giac::vectpoly8<giac::tdeg_t11>&, bool, bool, int&, giac::context const*, giac::gbasis_param_t, int, std::vector<giac::vectpoly8<giac::tdeg_t11>, std::allocator<giac::vectpoly8<giac::tdeg_t11> > >*) (cocoa.cc:17459)
==63991==    by 0x57023EB: bool giac::mod_gbasis<giac::tdeg_t11, int, long long>(giac::vectpoly8<giac::tdeg_t11>&, bool, bool, int&, giac::context const*, giac::gbasis_param_t, std::vector<giac::vectpoly8<giac::tdeg_t11>, std::allocator<giac::vectpoly8<giac::tdeg_t11> > >*) (cocoa.cc:18134)
==63991==    by 0x56EF262: giac::gbasis8(giac::vectpoly const&, giac::order_t&, giac::vectpoly&, giac::environment*, bool, bool, int&, giac::context const*, giac::gbasis_param_t, std::vector<giac::vectpoly, std::allocator<giac::vectpoly> >*) (cocoa.cc:19955)
==63991==    by 0x50DCEBC: giac::giac_gbasis(giac::vectpoly&, giac::gen const&, giac::environment*, int, int&, giac::context const*, giac::gbasis_param_t, std::vector<giac::vectpoly, std::allocator<giac::vectpoly> >*) (solve.cc:7606)
==63991==    by 0x50DC655: giac::gbasis(giac::vectpoly const&, giac::gen const&, bool, int, giac::environment*, int&, giac::context const*, giac::gbasis_param_t, std::vector<giac::vectpoly, std::allocator<giac::vectpoly> >*) (solve.cc:7752)
==63991==    by 0x50CECED: giac::_gbasis(giac::gen const&, giac::context const*) (solve.cc:9225)
==63991==    by 0x4B658A0: giac::algnum_convert(giac::gen const&, giac::gen&, giac::gen&, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen>&, giac::ext_param_t&, giac::context const*) (sym2poly.cc:4862)
==63991== 
==63991== Conditional jump or move depends on uninitialised value(s)
==63991==    at 0x52E5984: giac::smallmodrref(int, std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, giac::dbgprint_vector<giac::gen>&, std::vector<int, std::allocator<int> >&, std::vector<int, std::allocator<int> >&, long long&, int, int, int, int, int, int, int, int, bool, giac::smallmodrref_temp_t*, bool, int) (vecteur.cc:9494)
==63991==    by 0x533C16C: giac::mker(std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, std::vector<std::vector<int, std::allocator<int> >, std::allocator<std::vector<int, std::allocator<int> > > >&, int) (vecteur.cc:15662)
==63991==    by 0x533CD45: giac::mker(giac::dbgprint_vector<giac::gen> const&, giac::dbgprint_vector<giac::gen>&, int, giac::context const*) (vecteur.cc:15726)
==63991==    by 0x53042BA: mker (vecteur.cc:15774)
==63991==    by 0x53042BA: giac::mker(giac::dbgprint_vector<giac::gen> const&, giac::context const*) (???:15779)
==63991==    by 0x4B5D0B5: giac::algnum_rewritable(giac::gen const&, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen> const&, giac::dbgprint_vector<giac::gen> const&, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen> const&, giac::gen const&, giac::dbgprint_vector<giac::gen> const&, giac::gen const&, giac::gen const&, giac::gen const&, giac::gen const&, giac::gen const&, bool, bool, giac::ext_param_t&, giac::gen&, giac::context const*) (sym2poly.cc:4426)
==63991==    by 0x4B6AD1D: giac::algnum_normal(giac::gen&, giac::context const*) (sym2poly.cc:5275)
==63991==    by 0x4B6C0B7: giac::recursive_normal(giac::gen const&, bool, giac::context const*) (sym2poly.cc:5429)
==63991==    by 0x4B6E75A: giac::recursive_normal(giac::gen const&, giac::context const*) (sym2poly.cc:5536)
==63991==    by 0x58CF958: giac::apply(giac::gen const&, giac::gen (*)(giac::gen const&, giac::context const*), giac::context const*) (unary.cc:284)
==63991==    by 0x533236D: giac::egv(giac::dbgprint_vector<giac::gen> const&, giac::dbgprint_vector<giac::gen>&, giac::dbgprint_vector<giac::gen>&, giac::context const*, bool, bool, bool) (vecteur.cc:15314)
==63991==    by 0x5339B6E: giac::mjordan(giac::dbgprint_vector<giac::gen> const&, bool, giac::context const*) (vecteur.cc:15530)
==63991==    by 0x533A081: giac::jordan(giac::gen const&, bool, giac::context const*) (vecteur.cc:15548)
==63991== 
Root of x^3-2
Root of x^3-2

Evaluation time: 25.23
[[-408,0,-48-192*i,rootof([[-12,12*i,72+12*i,60-72*i,-108-132*i,396+84*i],[1,0,-9,-4,27,-36,-23]]),-48+192*i,0],[rootof([[4,-16,-40,76,212,-244],[1,0,-9,-4,27,-36,-23]]),rootof([[-8,-2,80,52,-152,182],[1,0,-9,-4,27,-36,-23]]),rootof([[-4,4*i,24+4*i,20-24*i,-36-44*i,132+28*i],[1,0,-9,-4,27,-36,-23]]),rootof([[-4*i,-4,40*i,72+8*i,32-84*i,-180+136*i],[1,0,-9,-4,27,-36,-23]]),rootof([[-4,-4*i,24-4*i,20+24*i,-36+44*i,132-28*i],[1,0,-9,-4,27,-36,-23]]),rootof([[-2*i,2,20*i,-36+4*i,-16-42*i,90+68*i],[1,0,-9,-4,27,-36,-23]])],[rootof([[8,2,-80,-52,152,-182],[1,0,-9,-4,27,-36,-23]]),408,rootof([[-2*i,-2,20*i,36+4*i,16-42*i,-90+68*i],[1,0,-9,-4,27,-36,-23]]),-24-96*i,rootof([[2*i,-2,-20*i,36-4*i,16+42*i,-90-68*i],[1,0,-9,-4,27,-36,-23]]),48-192*i],[204,rootof([[-6,24,60,-114,-318,366],[1,0,-9,-4,27,-36,-23]]),24+96*i,rootof([[12,-12*i,-72-12*i,-60+72*i,108+132*i,-396-84*i],[1,0,-9,-4,27,-36,-23]]),24-96*i,rootof([[6,6*i,-36+6*i,-30-36*i,54-66*i,-198+42*i],[1,0,-9,-4,27,-36,-23]])],[rootof([[-2,8,20,-38,-106,122],[1,0,-9,-4,27,-36,-23]]),rootof([[-8,-2,80,52,-152,182],[1,0,-9,-4,27,-36,-23]]),rootof([[2,-2*i,-12-2*i,-10+12*i,18+22*i,-66-14*i],[1,0,-9,-4,27,-36,-23]]),rootof([[5*i,5,-50*i,-90-10*i,-40+105*i,225-170*i],[1,0,-9,-4,27,-36,-23]]),rootof([[2,2*i,-12+2*i,-10-12*i,18-22*i,-66+14*i],[1,0,-9,-4,27,-36,-23]]),rootof([[-2*i,2,20*i,-36+4*i,-16-42*i,90+68*i],[1,0,-9,-4,27,-36,-23]])],[rootof([[-4,-1,40,26,-76,91],[1,0,-9,-4,27,-36,-23]]),102,rootof([[i,1,-10*i,-18-2*i,-8+21*i,45-34*i],[1,0,-9,-4,27,-36,-23]]),48+192*i,rootof([[-i,1,10*i,-18+2*i,-8-21*i,45+34*i],[1,0,-9,-4,27,-36,-23]]),12-48*i]],[[rootof([[-4,-1,40,26,-76,91],[1,0,-9,-4,27,-36,-23]])/102,1,0,0,0,0],[0,rootof([[-4,-1,40,26,-76,91],[1,0,-9,-4,27,-36,-23]])/102,0,0,0,0],[0,0,rootof([[48+12*i,12-48*i,-480-120*i,-312+840*i,912+636*i,-1092-2568*i],[1,0,-9,-4,27,-36,-23]])/2448,1,0,0],[0,0,0,rootof([[48+12*i,12-48*i,-480-120*i,-312+840*i,912+636*i,-1092-2568*i],[1,0,-9,-4,27,-36,-23]])/2448,0,0],[0,0,0,0,rootof([[48-12*i,12+48*i,-480+120*i,-312-840*i,912-636*i,-1092+2568*i],[1,0,-9,-4,27,-36,-23]])/2448,1],[0,0,0,0,0,rootof([[48-12*i,12+48*i,-480+120*i,-312-840*i,912-636*i,-1092+2568*i],[1,0,-9,-4,27,-36,-23]])/2448]]
// Time 25.24
```
