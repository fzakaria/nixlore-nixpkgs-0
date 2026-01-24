From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vkmark
Date: Sat, 24 Jan 2026 15:54:58 +0000
Message-ID: <483387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483387
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/88d3861acdd3d2f0e361767018218e51810df8a1#vkmark -v -L`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319841425/nixlog/1

### Relevant log output
```console
FAILED: [code=1] src/libvkmark-core.a.p/vulkan_state.cpp.o 
g++ -Isrc/libvkmark-core.a.p -Isrc -I../src -I/nix/store/lhzl3zl3mfl46grkmxda6j5921bki81j-vulkan-headers-1.4.335.0/include -I/nix/store/25hmkdxg74zzwjnzp6bqf1y1lwv455z5-assimp-6.0.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++17 '-DVKMARK_WINDOW_SYSTEM_DIR="/nix/store/nl2xli2z0srfnkh2payllmk6jv1cwyvc-vkmark-2025.01/lib/vkmark"' '-DVKMARK_DATA_DIR="/nix/store/nl2xli2z0srfnkh2payllmk6jv1cwyvc-vkmark-2025.01/share/vkmark"' '-DVKMARK_VERSION_STR="2025.01"' -fPIC -MD -MQ src/libvkmark-core.a.p/vulkan_state.cpp.o -MF src/libvkmark-core.a.p/vulkan_state.cpp.o.d -o src/libvkmark-core.a.p/vulkan_state.cpp.o -c ../src/vulkan_state.cpp
../src/vulkan_state.cpp: In member function 'void VulkanState::create_instance(VulkanWSI&)':
../src/vulkan_state.cpp:203:32: warning: 'vk::DebugUtilsMessengerCreateInfoEXT& vk::DebugUtilsMessengerCreateInfoEXT::setPfnUserCallback(PFN_vkDebugUtilsMessengerCallbackEXT)' is deprecated: This setter is deprecated. Use the one taking a function pointer type from the vk-namespace instead. [-Wdeprecated-declarations]
  195 |         auto const debug_create_info = vk::DebugUtilsMessengerCreateInfoEXT{}
      |                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  196 |             .setMessageSeverity(vk::DebugUtilsMessageSeverityFlagBitsEXT::eVerbose |
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  197 |                                 vk::DebugUtilsMessageSeverityFlagBitsEXT::eInfo |
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  198 |                                 vk::DebugUtilsMessageSeverityFlagBitsEXT::eWarning |
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  199 |                                 vk::DebugUtilsMessageSeverityFlagBitsEXT::eError)
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  200 |             .setMessageType(vk::DebugUtilsMessageTypeFlagBitsEXT::eGeneral |
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  201 |                             vk::DebugUtilsMessageTypeFlagBitsEXT::eValidation |
      |                             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  202 |                             vk::DebugUtilsMessageTypeFlagBitsEXT::ePerformance)
      |                             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  203 |             .setPfnUserCallback(debug_callback);
      |             ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
In file included from /nix/store/lhzl3zl3mfl46grkmxda6j5921bki81j-vulkan-headers-1.4.335.0/include/vulkan/vulkan.hpp:9625,
                 from ../src/vulkan_state.h:26,
                 from ../src/vulkan_state.cpp:23:
/nix/store/lhzl3zl3mfl46grkmxda6j5921bki81j-vulkan-headers-1.4.335.0/include/vulkan/vulkan_structs.hpp:32331:40: note: declared here
32331 |     DebugUtilsMessengerCreateInfoEXT & setPfnUserCallback( PFN_vkDebugUtilsMessengerCallbackEXT pfnUserCallback_ ) VULKAN_HPP_NOEXCEPT
      |                                        ^~~~~~~~~~~~~~~~~~
../src/vulkan_state.cpp:207:52: error: no matching function for call to 'vk::Instance::createDebugUtilsMessengerEXT(const vk::DebugUtilsMessengerCreateInfoEXT&, std::nullptr_t, const {anonymous}::DebugUtilsDispatcher&) const'
  207 |             instance().createDebugUtilsMessengerEXT(debug_create_info, nullptr, dud),
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/vulkan_state.cpp:207:52: note: there are 2 candidates
In file included from /nix/store/lhzl3zl3mfl46grkmxda6j5921bki81j-vulkan-headers-1.4.335.0/include/vulkan/vulkan.hpp:9624:
/nix/store/lhzl3zl3mfl46grkmxda6j5921bki81j-vulkan-headers-1.4.335.0/include/vulkan/vulkan_handles.hpp:21526:33: note: candidate 1: 'template<class Dispatch, typename std::enable_if<vk::detail::isDispatchLoader<Type>::value, bool>::type <anonymous> > vk::Result vk::Instance::createDebugUtilsMessengerEXT(const vk::DebugUtilsMessengerCreateInfoEXT*, const vk::AllocationCallbacks*, vk::DebugUtilsMessengerEXT*, const Dispatch&) const'
21526 |     VULKAN_HPP_NODISCARD Result createDebugUtilsMessengerEXT( const DebugUtilsMessengerCreateInfoEXT * pCreateInfo,
      |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/lhzl3zl3mfl46grkmxda6j5921bki81j-vulkan-headers-1.4.335.0/include/vulkan/vulkan_handles.hpp:21526:33: note: template argument deduction/substitution failed:
../src/vulkan_state.cpp:207:81: note:   cannot convert 'dud' (type 'const {anonymous}::DebugUtilsDispatcher') to type 'vk::DebugUtilsMessengerEXT*'
  207 |             instance().createDebugUtilsMessengerEXT(debug_create_info, nullptr, dud),
      |                                                                                 ^~~
/nix/store/lhzl3zl3mfl46grkmxda6j5921bki81j-vulkan-headers-1.4.335.0/include/vulkan/vulkan_handles.hpp:21535:7: note: candidate 2: 'template<class Dispatch, typename std::enable_if<vk::detail::isDispatchLoader<Type>::value, bool>::type <anonymous> > vk::ResultValueType<vk::DebugUtilsMessengerEXT>::type vk::Instance::createDebugUtilsMessengerEXT(const vk::DebugUtilsMessengerCreateInfoEXT&, vk::Optional<const vk::AllocationCallbacks>, const Dispatch&) const'
21535 |       createDebugUtilsMessengerEXT( const DebugUtilsMessengerCreateInfoEXT &      createInfo,
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/lhzl3zl3mfl46grkmxda6j5921bki81j-vulkan-headers-1.4.335.0/include/vulkan/vulkan_handles.hpp:21535:7: note: template argument deduction/substitution failed:
/nix/store/lhzl3zl3mfl46grkmxda6j5921bki81j-vulkan-headers-1.4.335.0/include/vulkan/vulkan_handles.hpp:21533:152: error: no type named 'type' in 'struct std::enable_if<false, bool>'
21533 |     template <typename Dispatch = VULKAN_HPP_DEFAULT_DISPATCHER_TYPE, typename std::enable_if<detail::isDispatchLoader<Dispatch>::value, bool>::type = true>
      |                                                                                                                                                        ^~~~
../src/vulkan_state.cpp:208:95: error: no matching function for call to 'ManagedResource<vk::DebugUtilsMessengerEXT>::ManagedResource(<brace-enclosed initializer list>)'
  208 |             [this, dud] (auto& d) {instance().destroyDebugUtilsMessengerEXT(d, nullptr, dud);}};
      |                                                                                               ^
../src/vulkan_state.cpp:208:95: note: there are 3 candidates
In file included from ../src/vulkan_state.h:28:
../src/managed_resource.h:40:5: note: candidate 1: 'ManagedResource<T>::ManagedResource(ManagedResource<T>&&) [with T = vk::DebugUtilsMessengerEXT]'
   40 |     ManagedResource(ManagedResource&& rhs)
      |     ^~~~~~~~~~~~~~~
../src/managed_resource.h:40:5: note: candidate expects 1 argument, 2 provided
../src/managed_resource.h:34:5: note: candidate 2: 'ManagedResource<T>::ManagedResource(T&&, Destructor&&) [with T = vk::DebugUtilsMessengerEXT; Destructor = std::function<void(vk::DebugUtilsMessengerEXT&)>]'
   34 |     ManagedResource(T&& raw, Destructor&& destructor)
      |     ^~~~~~~~~~~~~~~
../src/managed_resource.h:34:5: note: conversion of argument 1 would be ill-formed:
../src/managed_resource.h:32:5: note: candidate 3: 'constexpr ManagedResource<T>::ManagedResource() [with T = vk::DebugUtilsMessengerEXT]'
   32 |     ManagedResource() = default;
      |     ^~~~~~~~~~~~~~~
../src/managed_resource.h:32:5: note: candidate expects 0 arguments, 2 provided
```
### Additional context

`vkmark` fails to build with newer Vulkan headers until https://github.com/vkmark/vkmark/pull/80 or a similar fix is merged upstream.

We should probably backport this PR for now to fix the current build failure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0-rc5, NixOS, 26.05 (Yarara), 26.05.20260117.48ec8a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1`
 - nixpkgs: `/nix/store/ljhjhbqgn32b1xfpq9pjcpbva2j3yry5-source`

### Notify maintainers

@muscaln

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483387
