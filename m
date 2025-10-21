From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-parse: mark as broken
Date: Tue, 21 Oct 2025 01:05:08 +0000
Message-ID: <453902.rc2446476244@nixpkgs.nixlore.dev>
In-Reply-To: <453902.rc2446199215@nixpkgs.nixlore.dev>
References: <453902@nixpkgs.nixlore.dev> <453902.rc2446199215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453902#discussion_r2446476244
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -102,5 +102,8 @@ buildPythonPackage rec {
>      homepage = "https://github.com/DS4SD/docling-parse";
>      license = lib.licenses.mit;
>      maintainers = [ ];
> +    # error: no matching conversion for functional-style cast from 'bool' to 'nlohmann::basic_json<>'
> +    # See https://github.com/docling-project/docling-parse/issues/172 for context

And if you use its head, you get yet another build error:
```sh
docling-parse> /nix/store/imn7rahsrw2ckqdvnrq2wi4dd74509ih-nlohmann_json-3.12.0-unstable-20251020/include/nlohmann/json.hpp:839:5: note: candidate: ‘template<class CompatibleType, class U, typename std::enable_if<((! nlohmann::json_abi_v3_12_0::detail::is_basic_json<T>::value) && nlohmann::json_abi_v3_12_0::detail::is_compatible_type<nlohmann::json_abi_v3_12_0::basic_json<>, U>::value), int>::type <anonymous> > nlohmann::json_abi_v3_12_0::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType, CustomBaseClass>::basic_json(CompatibleType&&) [with U = CompatibleType; typename std::enable_if<((! nlohmann::json_abi_v3_12_0::detail::is_basic_json<U>::value) && nlohmann::json_abi_v3_12_0::detail::is_compatible_type<nlohmann::json_abi_v3_12_0::basic_json<ObjectType, ArrayType, StringType, BooleanType, NumberIntegerType, NumberUnsignedType, NumberFloatType, AllocatorType, JSONSerializer, BinaryType, CustomBaseClass>, U>::value), int>::type <anonymous> = U; ObjectType = std::map; ArrayType = std::vector; StringType = std::__cxx11::basic_string<char>; BooleanType = bool; NumberIntegerType = long int; NumberUnsignedType = long unsigned int; NumberFloatType = double; AllocatorType = std::allocator; JSONSerializer = nlohmann::json_abi_v3_12_0::adl_serializer; BinaryType = std::vector<unsigned char>; CustomBaseClass = void]’
docling-parse>   839 |     basic_json(CompatibleType && val) noexcept(noexcept( // NOLINT(bugprone-forwarding-reference-overload,bugprone-exception-escape)
docling-parse>       |     ^~~~~~~~~~
docling-parse> /nix/store/imn7rahsrw2ckqdvnrq2wi4dd74509ih-nlohmann_json-3.12.0-unstable-20251020/include/nlohmann/json.hpp:839:5: note:   template argument deduction/substitution failed:
docling-parse> /nix/store/imn7rahsrw2ckqdvnrq2wi4dd74509ih-nlohmann_json-3.12.0-unstable-20251020/include/nlohmann/json.hpp:838:116: error: no type named ‘type’ in ‘struct std::enable_if<false, int>’
docling-parse>   838 |                    !detail::is_basic_json<U>::value && detail::is_compatible_type<basic_json_t, U>::value, int > = 0 >
docling-parse>       |                                                                                                                    ^
```
