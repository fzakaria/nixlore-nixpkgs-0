From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbv: Add patch to fix build
Date: Sat, 24 Jan 2026 00:53:23 +0000
Message-ID: <482899.c3793273642@nixpkgs.nixlore.dev>
In-Reply-To: <482899@nixpkgs.nixlore.dev>
References: <482899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482899#issuecomment-3793273642
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482899`
Commit: [`4624d62e93ccbb39e35316149081b66c7a58f0da`](https://github.com/NixOS/nixpkgs/commit/4624d62e93ccbb39e35316149081b66c7a58f0da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4624d62e93ccbb39e35316149081b66c7a58f0da..pull/482899/head))
Merge: [`26d2c2649587326732ac0ceb61fd3b052b64a465`](https://github.com/NixOS/nixpkgs/commit/26d2c2649587326732ac0ceb61fd3b052b64a465)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21305260548

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gerbv
- pcb2gcode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gerbv
- pcb2gcode

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pcb2gcode

  :white_check_mark: 1 package built:

- gerbv

---

Error logs: `x86_64-darwin`

pcb2gcode
<pre>   67 |             return caster_type::try_convert(arg, result);
      |                    ^
/nix/store/9x24bz4hbbdg95g6bjylg0c4nk5l015k-boost-1.87.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization &#x27;boost::conversion::detail::try_lexical_convert&lt;std::string, MillFeedDirection::MillFeedDirection&gt;&#x27; requested here
   42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
      |                                         ^
/nix/store/9x24bz4hbbdg95g6bjylg0c4nk5l015k-boost-1.87.0-dev/include/boost/program_options/value_semantic.hpp:202:46: note: in instantiation of function template specialization &#x27;boost::lexical_cast&lt;std::string, MillFeedDirection::MillFeedDirection&gt;&#x27; requested here
  202 |             m_default_value_as_text = boost::lexical_cast&lt;std::string&gt;(v);
      |                                              ^
options.cpp:259:83: note: in instantiation of member function &#x27;boost::program_options::typed_value&lt;MillFeedDirection::MillFeedDirection&gt;::default_value&#x27; requested here
  259 |        (&quot;mill-feed-direction&quot;, po::value&lt;MillFeedDirection::MillFeedDirection&gt;()-&gt;default_value(MillFeedDirection::ANY),
      |                                                                                   ^
/nix/store/9x24bz4hbbdg95g6bjylg0c4nk5l015k-boost-1.87.0-dev/include/boost/type_traits/is_unsigned.hpp:38:38: note: integer value -1 is outside the valid range of values [0, 3] for the enumeration type &#x27;MillFeedDirection&#x27;
   38 |    static const no_cv_t minus_one = (static_cast&lt;no_cv_t&gt;(-1));
      |                                      ^
4 errors generated.
make[2]: *** [Makefile:1192: options.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-11621-3005729849/source&#x27;
make[1]: *** [Makefile:1350: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-11621-3005729849/source&#x27;
make: *** [Makefile:946: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pcb2gcode

  :white_check_mark: 1 package built:

- gerbv

---

Error logs: `aarch64-darwin`

pcb2gcode
<pre>   67 |             return caster_type::try_convert(arg, result);
      |                    ^
/nix/store/0989pkymnf7b0g4gdyk55c35dn2czgwl-boost-1.87.0-dev/include/boost/lexical_cast.hpp:42:41: note: in instantiation of function template specialization &#x27;boost::conversion::detail::try_lexical_convert&lt;std::string, MillFeedDirection::MillFeedDirection&gt;&#x27; requested here
   42 |         if (!boost::conversion::detail::try_lexical_convert(arg, result)) {
      |                                         ^
/nix/store/0989pkymnf7b0g4gdyk55c35dn2czgwl-boost-1.87.0-dev/include/boost/program_options/value_semantic.hpp:202:46: note: in instantiation of function template specialization &#x27;boost::lexical_cast&lt;std::string, MillFeedDirection::MillFeedDirection&gt;&#x27; requested here
  202 |             m_default_value_as_text = boost::lexical_cast&lt;std::string&gt;(v);
      |                                              ^
options.cpp:259:83: note: in instantiation of member function &#x27;boost::program_options::typed_value&lt;MillFeedDirection::MillFeedDirection&gt;::default_value&#x27; requested here
  259 |        (&quot;mill-feed-direction&quot;, po::value&lt;MillFeedDirection::MillFeedDirection&gt;()-&gt;default_value(MillFeedDirection::ANY),
      |                                                                                   ^
/nix/store/0989pkymnf7b0g4gdyk55c35dn2czgwl-boost-1.87.0-dev/include/boost/type_traits/is_unsigned.hpp:38:38: note: integer value -1 is outside the valid range of values [0, 3] for the enumeration type &#x27;MillFeedDirection&#x27;
   38 |    static const no_cv_t minus_one = (static_cast&lt;no_cv_t&gt;(-1));
      |                                      ^
4 errors generated.
make[2]: *** [Makefile:1192: options.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-3121-3159332469/source&#x27;
make[1]: *** [Makefile:1350: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-3121-3159332469/source&#x27;
make: *** [Makefile:946: all] Error 2</pre>
