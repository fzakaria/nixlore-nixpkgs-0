From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: usbguard
Date: Wed, 30 Sep 2026 14:12:59 +0000
Message-ID: <568672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568672
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```
nix build github:nixos/nixpkgs#usbguard
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347451612

### Relevant log output
```console
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
  382 |       std::conditional_t<!compare_has_valid_result_type<Compare, Key>(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
In file included from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:67:
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h: In instantiation of 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:287:9: error: no type named 'is_key_compare_to' in 'using absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >::params_type = using absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >::params_type = struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>' {aka 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'}
  287 |   using is_key_compare_to = typename params_type::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h: In instantiation of 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>':
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:296:15: error: 'insert_or_assign' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  296 |   using Base::insert_or_assign;
      |               ^~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:354:15: error: 'try_emplace' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  354 |   using Base::try_emplace;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:421:15: error: 'at' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  421 |   using Base::at;
      |               ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:432:15: error: 'contains' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  432 |   using Base::contains;
      |               ^~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:444:15: error: 'count' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  444 |   using Base::count;
      |               ^~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:450:15: error: 'equal_range' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  450 |   using Base::equal_range;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:461:15: error: 'find' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  461 |   using Base::find;
      |               ^~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:473:15: error: 'lower_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  473 |   using Base::lower_bound;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:485:15: error: 'upper_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  485 |   using Base::upper_bound;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:502:24: error: 'operator[]' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  502 |   using Base::operator[];
      |                        ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'struct absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:885:8:   required from 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  885 | struct map_params_impl
      |        ^~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1342:9:   required from 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >'
 1342 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
  382 |       std::conditional_t<!compare_has_valid_result_type<Compare, Key>(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1342:9: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1342 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree_node<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1343:9:   required from 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >'
 1343 |   using field_type = typename node_type::field_type;
      |         ^~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:496:9: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  496 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:777:53: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  777 |   SearchResult<size_type, is_key_compare_to::value> lower_bound(
      |                                                     ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1776:52: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1776 |   SearchResult<iterator, is_key_compare_to::value> internal_locate(
      |                                                    ^~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1781:52: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1781 |   SearchResult<iterator, is_key_compare_to::value> internal_lower_bound(
      |                                                    ^~~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'constexpr const bool absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >::kIsKeyCompareStringAdapted':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:390:53:   required from 'constexpr const bool absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >::kIsKeyCompareTransparent'
  390 |       IsTransparent<original_key_compare>::value || kIsKeyCompareStringAdapted;
      |                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:49:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   49 |   using key_arg =
      |         ^~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
  382 |       std::conditional_t<!compare_has_valid_result_type<Compare, Key>(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
In file included from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:67:
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h: In instantiation of 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:287:9: error: no type named 'is_key_compare_to' in 'using absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >::params_type = using absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >::params_type = struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>' {aka 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'}
  287 |   using is_key_compare_to = typename params_type::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h: In instantiation of 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>':
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:296:15: error: 'insert_or_assign' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  296 |   using Base::insert_or_assign;
      |               ^~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:354:15: error: 'try_emplace' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  354 |   using Base::try_emplace;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:421:15: error: 'at' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  421 |   using Base::at;
      |               ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:432:15: error: 'contains' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  432 |   using Base::contains;
      |               ^~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:444:15: error: 'count' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  444 |   using Base::count;
      |               ^~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:450:15: error: 'equal_range' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  450 |   using Base::equal_range;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:461:15: error: 'find' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  461 |   using Base::find;
      |               ^~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:473:15: error: 'lower_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  473 |   using Base::lower_bound;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:485:15: error: 'upper_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  485 |   using Base::upper_bound;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:502:24: error: 'operator[]' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  502 |   using Base::operator[];
      |                        ^
src/Library/IPCClientPrivate.cpp: In member function 'usbguard::IPC::MessagePointer usbguard::IPCClientPrivate::qbIPCSendRecvMessage(usbguard::IPC::MessageType&)':
src/Library/IPCClientPrivate.cpp:226:30: warning: ignoring return value of 'bool google::protobuf::MessageLite::SerializeToString(std::string*) const', declared with attribute 'nodiscard' [-Wunused-result]
  226 |     message.SerializeToString(&payload);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
In file included from /nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/generated_enum_util.h:25,
                 from /nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:39:
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/message_lite.h:608:44: note: declared here
  608 |   PROTOBUF_FUTURE_ADD_EARLY_NODISCARD bool SerializeToString(
      |                                            ^~~~~~~~~~~~~~~~~
src/Library/IPCPrivate.hpp: In instantiation of 'usbguard::IPC::MessagePointer usbguard::IPC::MessageHandler<C>::payloadToMessage(const std::string&) [with C = usbguard::IPCClientPrivate; usbguard::IPC::MessagePointer = std::unique_ptr<google::protobuf::Message>; std::string = std::__cxx11::basic_string<char>]':
src/Library/IPCClientPrivate.cpp:357:46:   required from here
  357 |       auto message = handler.payloadToMessage(payload);
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
src/Library/IPCPrivate.hpp:78:33: warning: ignoring return value of 'bool google::protobuf::MessageLite::ParseFromString(std::string_view)', declared with attribute 'nodiscard' [-Wunused-result]
   78 |         message->ParseFromString(payload);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/message_lite.h:534:3: note: declared here
  534 |   ParseFromString(absl::string_view data);
      |   ^~~~~~~~~~~~~~~
At global scope:
cc1plus: note: unrecognized command-line option '-Wno-deprecated-register' may have been intended to silence earlier diagnostics
make[2]: *** [Makefile:1784: src/Library/libusbguard_la-IPCPrivate.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
At global scope:
cc1plus: note: unrecognized command-line option '-Wno-deprecated-register' may have been intended to silence earlier diagnostics
make[2]: *** [Makefile:1777: src/Library/libusbguard_la-IPCClientPrivate.lo] Error 1
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:2737: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:1064: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20260928.7a0f122`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/0m7d5p4262m5bv2jynm6zpcfgkwca855-source`

### Notify maintainers

@tnias
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568672
