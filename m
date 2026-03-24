From: "mitchallain" <mitchallain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fmt_12: 12.0.0 -> 12.1.0
Date: Tue, 24 Mar 2026 16:31:00 +0000
Message-ID: <503095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503095
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Update `fmt_12` from 12.0.0 to 12.1.0.

This fixes a clang-tidy failure when processing files that include `fmt/std.h` with clang 19+ ([fmtlib/fmt#4552](https://github.com/fmtlib/fmt/issues/4552)). The issue was caused by incorrect consteval behavior triggered during CMake's `__run_co_compile` mechanism, producing errors like:
- "implicit instantiation of undefined template `type_is_unformattable_for`"
- "call to consteval function...is not a constant expression"

The fix was released in [fmt 12.1.0](https://github.com/fmtlib/fmt/blob/12.1.0/ChangeLog.md).

## Things done

- [x] Built on x86_64-linux
- [x] All 21 upstream tests pass

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503095
base-commit: e48985617670d5ef2ab89e5e200e8c753c66c198
