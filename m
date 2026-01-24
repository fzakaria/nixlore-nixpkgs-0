From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sat, 24 Jan 2026 21:09:40 +0000
Message-ID: <476455.c3795515534@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-3795515534
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aware70 - this PR is taking the place of #428369 to update the tracy package (and split it into versions) but is showing a build failure in supercell-wx. I see from the referenced PR that this happened before on that, though I don't understand the relationship. Is it sensitive to tracy version or something about the build environment?

Unfortunately the attached build log doesn't give me much of a clue in regards to what went wrong:
```
 4845 |       return __format::__do_vformat_to(std::move(__out), __fmt, __args, &__loc);
      |              ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/format:4845:39: note: there is 1 candidate
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/format:4678:5: note: candidate 1: 'template _Out std::__format::__do_vformat_to(_Out, std::basic_string_view<_CharT>, const std::basic_format_args<_Context>&, const std::locale*)'
 4678 |     __do_vformat_to(_Out __out, basic_string_view<_CharT> __fmt,
      |     ^~~~~~~~~~~~~~~
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/format:4678:5: note: template argument deduction/substitution failed:
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/format:4845:39: note:   mismatched types 'const std::basic_format_args<_Context>' and 'int'
 4845 |       return __format::__do_vformat_to(std::move(__out), __fmt, __args, &__loc);
      |              ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
