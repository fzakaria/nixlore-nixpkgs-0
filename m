From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 18:29:50 +0000
Message-ID: <463804.c3566950765@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566950765
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that indeed libc++ does bounds checking on `vector<T>::operator[]` (idk in general but at least in this specific instantiation of `vector`):
```
template <class _Tp, class _Allocator>
_LIBCPP_CONSTEXPR_SINCE_CXX20 inline _LIBCPP_HIDE_FROM_ABI typename vector<_Tp, _Allocator>::reference
vector<_Tp, _Allocator>::operator[](size_type __n) _NOEXCEPT {
  _LIBCPP_ASSERT_VALID_ELEMENT_ACCESS(__n < size(), "vector[] index out of bounds");
  return this->__begin_[__n];
}
// and so on and so forth for other template soup versions of operator[]
```
According to https://libcxx.llvm.org/Hardening.html there might be a way to disable these runtime checks using something like `-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_NONE`. I'll test it out and report back. But my understanding is that unlike C, `&buf[size]` is not guaranteed to desugar into `&(buf + size)` in C++. It is unfortunate that this is a prevalent pattern in Giac—I think the way forward for the time being is to try and disable these checks when building with Clang, but in the future it might make sense to switch over to `&buf[size-1]+1`.
