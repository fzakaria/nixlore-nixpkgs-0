From: "George-Miao" <George-Miao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bambu-sudio: Failed to build on x86_64-linux
Date: Fri, 29 Aug 2025 05:02:54 +0000
Message-ID: <438129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438129
X-GitHub-Login: George-Miao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm getting an identical error with https://github.com/NixOS/nixpkgs/issues/377178, with the compiled failed on `return std::make_pair(Sphere_3(), false);`

### Steps to reproduce

- Use latest unstable nixpkgs and try install bambu-studio
- Compile fails

### Expected behaviour

It should compile

### Screenshots

_No response_

### Relevant log output
```console
error: builder for '/nix/store/sm673w8l2i2cmsyxmbj4iv1jbhpz2dm3-bambu-studio-01.10.02.76.drv' failed with exit code 1;
       last 25 log lines:
       >                  from /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Cartesian/Cartesian_base.h:25,
       >                  from /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Simple_cartesian.h:20,
       >                  from /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Exact_predicates_exact_constructions_kernel.h:20,
       >                  from /build/source/src/libigl/igl/copyleft/cgal/assign.h:12,
       >                  from /build/source/src/libigl/igl/copyleft/cgal/mesh_boolean.cpp:11:
       > In copy constructor 'boost::tuples::cons<HT, TT>::cons(const boost::tuples::cons<HT, TT>&) [with HT = CGAL::Point_3<CGAL::Epick>; TT = boost::tuples::cons<double, boost::tuples::cons<CGAL::Sign, boost::tuples::null_type> >]',
       >     inlined from 'boost::tuples::tuple<CGAL::Point_3<CGAL::Epick>, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type>::tuple(boost::tuples::tuple<CGAL::Point_3<CGAL::Epick>, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type>&&)' at /nix/store/0h1hk93a8by3al9r2fpw8ml60nfwr0nv-boost-1.86.0-dev/include/boost/tuple/detail/tuple_basic.hpp:479:7,
       >     inlined from 'CGAL::SphereC3<CGAL::Epick>::SphereC3(CGAL::SphereC3<CGAL::Epick>&&)' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Cartesian/Sphere_3.h:28:7,
       >     inlined from 'CGAL::Sphere_3<CGAL::Epick>::Sphere_3(CGAL::Sphere_3<CGAL::Epick>&&)' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Sphere_3.h:31:7,
       >     inlined from 'constexpr std::pair<_T1, _T2>::pair(_U1&&, _U2&&) [with _U1 = CGAL::Sphere_3<CGAL::Epick>; _U2 = bool; typename std::enable_if<(std::_PCC<true, _T1, _T2>::_MoveConstructiblePair<_U1, _U2>() && std::_PCC<true, _T1, _T2>::_ImplicitlyMoveConvertiblePair<_U1, _U2>()), bool>::type <anonymous> = true; _T1 = CGAL::Sphere_3<CGAL::Epick>; _T2 = bool]' at /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/include/c++/14.3.0/bits/stl_pair.h:882:4,
       >     inlined from 'constexpr std::pair<typename std::__strip_reference_wrapper<typename std::decay<_Tp>::type>::__type, typename std::__strip_reference_wrapper<typename std::decay<_Tp2>::type>::__type> std::make_pair(_T1&&, _T2&&) [with _T1 = CGAL::Sphere_3<CGAL::Epick>; _T2 = bool]' at /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/include/c++/14.3.0/bits/stl_pair.h:1137:72,
       >     inlined from 'std::pair<CGAL::Sphere_3<CGAL::Epick>, bool> CGAL::Epic_converter<IK>::operator()(const typename IK::Sphere_3&) const [with IK = CGAL::Simple_cartesian<CGAL::Interval_nt<false> >]' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Epic_converter.h:331:44,
       >     inlined from 'CGAL::Static_filtered_predicate<AK, FP, EpicP>::result_type CGAL::Static_filtered_predicate<AK, FP, EpicP>::operator()(const A1&, const A2&) const [with A1 = CGAL::Sphere_3<CGAL::Epeck>; A2 = CGAL::Bbox_3; AK = CGAL::Simple_cartesian<CGAL::Interval_nt<false> >; FP = CGAL::Filtered_predicate<CGAL::CommonKernelFunctors::Do_intersect_3<CGAL::Simple_cartesian<__gmp_expr<__mpq_struct [1], __mpq_struct [1]> > >, CGAL::CommonKernelFunctors::Do_intersect_3<CGAL::Simple_cartesian<CGAL::Interval_nt<false> > >, CGAL::Exact_converter<CGAL::Epeck, CGAL::Simple_cartesian<__gmp_expr<__mpq_struct [1], __mpq_struct [1]> > >, CGAL::Approx_converter<CGAL::Epeck, CGAL::Simple_cartesian<CGAL::Interval_nt<false> > >, true>; EpicP = CGAL::internal::Static_filters_predicates::Do_intersect_3<CGAL::Filtered_kernel_base<CGAL::Type_equality_wrapper<CGAL::Cartesian_base_no_ref_count<double, CGAL::Epick>, CGAL::Epick> >, CGAL::internal::Static_filters<CGAL::Filtered_kernel_base<CGAL::Type_equality_wrapper<CGAL::Cartesian_base_no_ref_count<double, CGAL::Epick>, CGAL::Epick> > > >]' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Static_filtered_predicate.h:44:10,
       >     inlined from 'CGAL::Comparison_result CGAL::AABB_traits_3<GeomTraits, AABBPrimitive, BboxMap>::Compare_distance::operator()(const Point&, const CGAL::AABB_traits_3<GeomTraits, AABBPrimitive, BboxMap>::Bounding_box&, const Point&, CGAL::Tag_false) const [with GeomTraits = CGAL::Epeck; AABBPrimitive = CGAL::AABB_triangle_primitive_3<CGAL::Epeck, __gnu_cxx::__normal_iterator<CGAL::Triangle_3<CGAL::Epeck>*, std::vector<CGAL::Triangle_3<CGAL::Epeck> > >, std::integral_constant<bool, false> >; BboxMap = CGAL::Default]' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/AABB_traits_3.h:414:11:
       > /nix/store/0h1hk93a8by3al9r2fpw8ml60nfwr0nv-boost-1.86.0-dev/include/boost/tuple/detail/tuple_basic.hpp:314:27: warning: '<unnamed>.CGAL::Sphere_3<CGAL::Epick>::<unnamed>.CGAL::SphereC3<CGAL::Epick>::base.boost::tuples::tuple<CGAL::Point_3<CGAL::Epick>, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type>::<unnamed>.boost::tuples::cons<CGAL::Point_3<CGAL::Epick>, boost::tuples::cons<double, boost::tuples::cons<CGAL::Sign, boost::tuples::null_type> > >::head' may be used uninitialized [-Wmaybe-uninitialized]
       >   314 |   cons( const cons& u ) : head(u.head), tail(u.tail) {}
       >       |                           ^~~~~~~~~~~~
       > In file included from /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Static_filtered_predicate.h:15,
       >                  from /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Lazy_kernel.h:18,
       >                  from /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Exact_predicates_exact_constructions_kernel.h:27:
       > /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Epic_converter.h: In function 'CGAL::Comparison_result CGAL::AABB_traits_3<GeomTraits, AABBPrimitive, BboxMap>::Compare_distance::operator()(const Point&, const CGAL::AABB_traits_3<GeomTraits, AABBPrimitive, BboxMap>::Bounding_box&, const Point&, CGAL::Tag_false) const [with GeomTraits = CGAL::Epeck; AABBPrimitive = CGAL::AABB_triangle_primitive_3<CGAL::Epeck, __gnu_cxx::__normal_iterator<CGAL::Triangle_3<CGAL::Epeck>*, std::vector<CGAL::Triangle_3<CGAL::Epeck> > >, std::integral_constant<bool, false> >; BboxMap = CGAL::Default]':
       > /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Epic_converter.h:331:27: note: '<anonymous>' declared here
       >   331 |     return std::make_pair(Sphere_3(), false);
       >       |                           ^~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/sm673w8l2i2cmsyxmbj4iv1jbhpz2dm3-bambu-studio-01.10.02.76.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250310.abd72d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/n4if0kf54p9gxsczs1lraf6fc5iics5k-source`

### Notify maintainers

@zhaofengli @dsluijk

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438129
