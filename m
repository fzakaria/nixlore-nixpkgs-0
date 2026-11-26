From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 18:28:28 +0000
Message-ID: <540082.c7200503434@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7200503434
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure of `xgboostWithCuda` on `x86_64-linux`:
```log
[...]
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/cuda/std/__functional/invoke.h:202:173: error: static assertion failed: Attempt to use an extended __device__ lambda in a context that requires querying its return type in host code. Use a named function object, an extended __host__ __device__ lambda, cuda::proclaim_return_type, or an extended __device__ lambda with a trailing return type instead ([] __device__ (...) -> RETURN_TYPE {...}).
  202 |   static_assert(
      |               ~~                                                                                                                                                            ^                                                                                        
  • '(((!(bool)__nv_extended_device_lambda_trait_helper<__nv_dl_wrapper_t<__nv_dl_tag<long unsigned int (xgboost::common::SketchContainer::*)(const xgboost::Context*, xgboost::common::Span<xgboost::common::WQSummary<>::Entry, 18446744073709551615>, xgboost::common::Span<long unsigned int, 18446744073709551615>), &xgboost::common::SketchContainer::ScanInput, 2> > >::value) || ((bool)__nv_extended_host_device_lambda_trait_helper<__nv_dl_wrapper_t<__nv_dl_tag<long unsigned int (xgboost::common::SketchContainer::*)(const xgboost::Context*, xgboost::common::Span<xgboost::common::WQSummary<>::Entry, 18446744073709551615>, xgboost::common::Span<long unsigned int, 18446744073709551615>), &xgboost::common::SketchContainer::ScanInput, 2> > >::value)) || ((bool)__nv_extended_device_lambda_with_trailing_return_trait_helper<__nv_dl_wrapper_t<__nv_dl_tag<long unsigned int (xgboost::common::SketchContainer::*)(const xgboost::Context*, xgboost::common::Span<xgboost::common::WQSummary<>::Entry, 18446744073709551615>, xgboost::common::Span<long unsigned int, 18446744073709551615>), &xgboost::common::SketchContainer::ScanInput, 2> > >::value))' evaluates to false
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/cuda/std/__iterator/reverse_iterator.h: In instantiation of 'constexpr cuda::std::__4::reverse_iterator<_Iter>::pointer cuda::std::__4::reverse_iterator<_Iter>::operator->() const [with _Iter2 = thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry>; bool __cccl_true_ = true; typename __cccl_select<(__has_const_arrow<_Iter2> && __cccl_true_)>::type<int> <anonymous> = 0; _Iter = thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry>; pointer = cuda::std::__4::__iterator_traits<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry>, cuda::std::__4::__iterator_traits_selection::__specifies_members>::pointer]':
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/cuda/std/__memory/pointer_traits.h:193:40:   required from 'constexpr auto cuda::std::__4::to_address(const _Pointer&) [with _Pointer = reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >; typename enable_if<__is_fancy_pointer<_Pointer>, int>::type <anonymous> = 0]'
  193 |     return ::cuda::std::to_address(__ptr.operator->());
      |                        ~~~~~~~~~~~~~~~~^~
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/cuda/std/__iterator/concepts.h:503:643:   required by substitution of 'template<class ... _As> char (& cuda::std::__4::__contiguous_iterator__CCCL_CONCEPT_FRAGMENT_(__cccl_tag<_As ...>*, decltype (& __contiguous_iterator__CCCL_CONCEPT_FRAGMENT_impl_<_As ...>)))[1] [with _As = {cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >}]'
  503 | _CCCL_CONCEPT_FRAGMENT(
      |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   ^     
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/cuda/std/__iterator/concepts.h:513:83:   required from 'constexpr const bool cuda::std::__4::contiguous_iterator<cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> > >'
  513 | _CCCL_CONCEPT contiguous_iterator = _CCCL_FRAGMENT(__contiguous_iterator_, _Ip);
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~  ^                                                       
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/thrust/type_traits/is_contiguous_iterator.h:100:50:   required from 'constexpr const bool thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::detail::is_contiguous_iterator_impl_v<cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> > >'
  100 | inline constexpr bool is_contiguous_iterator_impl_v =
      |                                     ~~~~~~~~~~~~~^~~~                          
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/thrust/type_traits/is_contiguous_iterator.h:133:36:   required from 'constexpr const bool thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::is_contiguous_iterator_v<cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> > >'
  133 | constexpr bool is_contiguous_iterator_v = detail::is_contiguous_iterator_impl_v<::cuda::std::remove_cvref_t<Iterator>>;
      |                            ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/thrust/type_traits/unwrap_contiguous_iterator.h:35:23:   required from 'auto thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::try_unwrap_contiguous_iterator(Iterator) [with Iterator = cuda::std::__4::reverse_iterator<device_ptr<xgboost::common::WQSummary<>::Entry> >]'
   35 |   if constexpr (thrust::is_contiguous_iterator_v<Iterator>)
      |               ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/thrust/system/cuda/detail/scan_by_key.h:70:60:   required from 'ValuesOutIt thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::cuda_cub::detail::inclusive_scan_by_key_n(thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::cuda_cub::execution_policy<Derived>&, KeysInIt, ValuesInIt, ValuesOutIt, SizeT, EqualityOpT, ScanOpT) [with Derived = thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::detail::execute_with_allocator<dh::detail::XGBCachingDeviceAllocatorImpl<char>, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::cuda_cub::execute_on_stream_nosync_base>; KeysInIt = thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::transform_iterator<__nv_dl_wrapper_t<__nv_dl_tag<long unsigned int (xgboost::common::SketchContainer::*)(const xgboost::Context*, xgboost::common::Span<xgboost::common::WQSummary<>::Entry, 18446744073709551615>, xgboost::common::Span<long unsigned int, 18446744073709551615>), &xgboost::common::SketchContainer::ScanInput, 1>, xgboost::common::Span<long unsigned int, 18446744073709551615> >, cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::counting_iterator<long unsigned int, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::use_default, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::use_default, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::use_default, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::__compile_time_value<1> > >, long unsigned int, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::use_default>; ValuesInIt = cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >; ValuesOutIt = cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >; EqualityOpT = cuda::std::__4::equal_to<long unsigned int>; ScanOpT = __nv_dl_wrapper_t<__nv_dl_tag<long unsigned int (xgboost::common::SketchContainer::*)(const xgboost::Context*, xgboost::common::Span<xgboost::common::WQSummary<>::Entry, 18446744073709551615>, xgboost::common::Span<long unsigned int, 18446744073709551615>), &xgboost::common::SketchContainer::ScanInput, 2> >; SizeT = long int]'
   70 |   auto values_unwrap = thrust::try_unwrap_contiguous_iterator(values);
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/thrust/system/cuda/detail/scan_by_key.h:233:40:   required from 'ValOutputIt thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::cuda_cub::inclusive_scan_by_key(execution_policy<Derived>&, KeyInputIt, KeyInputIt, ValInputIt, ValOutputIt, BinaryPred, ScanOp) [with Derived = thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::detail::execute_with_allocator<dh::detail::XGBCachingDeviceAllocatorImpl<char>, execute_on_stream_nosync_base>; KeyInputIt = thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::transform_iterator<__nv_dl_wrapper_t<__nv_dl_tag<long unsigned int (xgboost::common::SketchContainer::*)(const xgboost::Context*, xgboost::common::Span<xgboost::common::WQSummary<>::Entry, 18446744073709551615>, xgboost::common::Span<long unsigned int, 18446744073709551615>), &xgboost::common::SketchContainer::ScanInput, 1>, xgboost::common::Span<long unsigned int, 18446744073709551615> >, cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::counting_iterator<long unsigned int, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::use_default, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::use_default, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::use_default, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::__compile_time_value<1> > >, long unsigned int, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::use_default>; ValInputIt = cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >; ValOutputIt = cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >; BinaryPred = cuda::std::__4::equal_to<long unsigned int>; ScanOp = __nv_dl_wrapper_t<__nv_dl_tag<long unsigned int (xgboost::common::SketchContainer::*)(const xgboost::Context*, xgboost::common::Span<xgboost::common::WQSummary<>::Entry, 18446744073709551615>, xgboost::common::Span<long unsigned int, 18446744073709551615>), &xgboost::common::SketchContainer::ScanInput, 2> >]'
  233 |   THRUST_CDP_DISPATCH(
      |         ~~~~~~~~~~~~~~                 ^                                                                                                               
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/thrust/detail/scan.inl:182:29:   required from 'OutputIterator thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::inclusive_scan_by_key(const detail::execution_policy_base<DerivedPolicy>&, InputIterator1, InputIterator1, InputIterator2, OutputIterator, BinaryPredicate, AssociativeOperator) [with DerivedPolicy = detail::execute_with_allocator<dh::detail::XGBCachingDeviceAllocatorImpl<char>, cuda_cub::execute_on_stream_nosync_base>; InputIterator1 = transform_iterator<__nv_dl_wrapper_t<__nv_dl_tag<long unsigned int (xgboost::common::SketchContainer::*)(const xgboost::Context*, xgboost::common::Span<xgboost::common::WQSummary<>::Entry, 18446744073709551615>, xgboost::common::Span<long unsigned int, 18446744073709551615>), &xgboost::common::SketchContainer::ScanInput, 1>, xgboost::common::Span<long unsigned int, 18446744073709551615> >, cuda::std::__4::reverse_iterator<counting_iterator<long unsigned int, use_default, use_default, use_default, __compile_time_value<1> > >, long unsigned int, use_default>; InputIterator2 = cuda::std::__4::reverse_iterator<device_ptr<xgboost::common::WQSummary<>::Entry> >; OutputIterator = cuda::std::__4::reverse_iterator<device_ptr<xgboost::common::WQSummary<>::Entry> >; BinaryPredicate = cuda::std::__4::equal_to<long unsigned int>; AssociativeOperator = __nv_dl_wrapper_t<__nv_dl_tag<long unsigned int (xgboost::common::SketchContainer::*)(const xgboost::Context*, xgboost::common::Span<xgboost::common::WQSummary<>::Entry, 18446744073709551615>, xgboost::common::Span<long unsigned int, 18446744073709551615>), &xgboost::common::SketchContainer::ScanInput, 2> >]'
  182 |   return inclusive_scan_by_key(
      |        ~~~~~~~~~~~~~~~~~~~~~^~~                                                                                                     
/build/source/src/common/quantile.cu:418:30:   required from here
  418 |   thrust::inclusive_scan_by_key(ctx->CUDACtx()->CTP(), key_it, key_it + entries.size(), val_it,
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  419 |                                 val_it, thrust::equal_to<size_t>{},
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  420 |                                 [] __device__(SketchEntry const &r, SketchEntry const &l) {
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  421 |                                   // Only accumulate for the first type of duplication.
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  422 |                                   if (l.value - r.value == 0 && l.rmin - r.rmin != 0) {
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  423 |                                     auto w = l.wmin + r.wmin;
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~
  424 |                                     SketchEntry v{l.rmin, l.rmin + w, w, l.value};
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  425 |                                     return v;
      |                                     ~~~~~~~~~
  426 |                                   }
      |                                   ~
  427 |                                   return l;
      |                                   ~~~~~~~~~
  428 |                                 });
      |                                 ~~~
  429 | 
      |                               
  430 |   auto d_columns_ptr_out = this->columns_ptr_tmp_.DeviceSpan();
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  431 |   // thrust unique_by_key preserves the first element.
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  432 |   auto n_uniques =
      |   ~~~~~~~~~~~~~~~~            
  433 |       dh::SegmentedUnique(ctx->CUDACtx()->CTP(), d_columns_ptr_in.data(),
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  434 |                           d_columns_ptr_in.data() + d_columns_ptr_in.size(), entries.data(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  435 |                           entries.data() + entries.size(), d_columns_ptr_out.data(), entries.data(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  436 |                           detail::SketchUnique{});
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~
  437 |   CopyTo(d_columns_ptr_in, d_columns_ptr_out);
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  438 | 
      |                               
  439 |   timer_.Stop(__func__);
      |   ~~~~~~~~~~~~~~~~~~~~~~      
  440 |   return n_uniques;
      |   ~~~~~~~~~~~~~~~~~           
  441 | }
      | ~                             
  442 | 
      |                               
  443 | void SketchContainer::Prune(Context const *ctx, std::size_t to) {
      | ~                             
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/cuda/std/__iterator/reverse_iterator.h:165:37: error: could not convert 'cuda::std::__4::prev<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >(((const cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >*)this)->cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >::current, 1).thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry>::thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::pointer<xgboost::common::WQSummary<>::Entry, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::cuda_cub::tag, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_reference<xgboost::common::WQSummary<>::Entry>, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >.thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::pointer<xgboost::common::WQSummary<>::Entry, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::cuda_cub::tag, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_reference<xgboost::common::WQSummary<>::Entry>, thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >::operator->()' from 'xgboost::common::WQSummary<>::Entry*' to 'cuda::std::__4::reverse_iterator<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry> >::pointer' {aka 'cuda::std::__4::__iterator_traits<thrust::_V_300500_SM_750_800_860_890_900_1000_1030_1070_1200_1210::device_ptr<xgboost::common::WQSummary<>::Entry>, cuda::std::__4::__iterator_traits_selection::__specifies_members>::pointer'}
  165 |       return ::cuda::std::prev(current).operator->();
      |        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                     |
      |                                     xgboost::common::WQSummary<>::Entry*
/nix/store/25bx26b5nv3ay2ikrh58qag3qkh8s30r-cuda13.5-cccl-13.3.5.0.6/include/thrust/detail/pointer.h:189:1: note: explicit conversion function was not considered
  189 |   _CCCL_HOST_DEVICE explicit pointer(OtherElement* ptr)
      | ^ ~~~~~
make[2]: *** [src/CMakeFiles/objxgboost.dir/build.make:1790: src/CMakeFiles/objxgboost.dir/common/quantile.cu.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[...]
make[1]: *** [CMakeFiles/Makefile2:1293: src/CMakeFiles/objxgboost.dir/all] Error 2
make: *** [Makefile:169: all] Error 2
```
Hydra doesn't build CUDA packages, and the latest merged PR with `nixpkgs-review` that built it successfully is https://github.com/NixOS/nixpkgs/pull/570094#issuecomment-6098403193
