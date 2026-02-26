From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.step
Date: Thu, 26 Feb 2026 07:14:30 +0000
Message-ID: <494262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494262
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Simply trying to use the package (eg. `nix-shell -p nixPackages.step`) results in a build error. The version in 25.05 builds correctly, while it fails in 25.11.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/320951497

### Relevant log output
```console
/build/step-25.08.3/stepcore/types.h:41:37: error: no matching function for call to ‘QString::arg(const StepCore::Color&, int, int, QLatin1Char)’
   41 |     return QStringLiteral("#%1").arg(v, 8, 16, QLatin1Char('0'));
      |                                     ^
In file included from /nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/QString:1,
                 from /build/step-25.08.3/stepcore/object.h:15:
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:324:27: note: candidate: ‘template<class T, typename std::enable_if<conjunction_v<std::disjunction<std::is_integral<_Tp>, std::conjunction<std::is_enum<_Tp>, std::negation<q23::is_scoped_enum<E, is_enum_v<E> > > > >, std::negation<std::disjunction<std::is_same<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type, _Float16>, std::is_same<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type, qfloat16>, std::is_floating_point<_Tp> > >, std::negation<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv< <template-parameter-1-1> >::type> >, std::is_convertible<T, QAnyStringView> > > >, bool>::type <anonymous> > QString QString::arg(T, int, int, QChar) const’
  324 |     [[nodiscard]] QString arg(T a, int fieldWidth = 0, int base = 10,
      |                           ^~~
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:324:27: note:   template argument deduction/substitution failed:
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:323:53: error: no type named ‘type’ in ‘struct std::enable_if<false, bool>’
  323 |     template <typename T, if_integral_non_char<T> = true>
      |                                                     ^~~~
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:339:27: note: candidate: ‘template<class T, typename std::enable_if<std::disjunction<std::is_same<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type, _Float16>, std::is_same<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type, qfloat16>, std::is_floating_point<_Tp> >::value, bool>::type <anonymous> > QString QString::arg(T, int, char, int, QChar) const’
  339 |     [[nodiscard]] QString arg(T a, int fieldWidth = 0, char format = 'g', int precision = -1,
      |                           ^~~
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:339:27: note:   template argument deduction/substitution failed:
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:338:50: error: no type named ‘type’ in ‘struct std::enable_if<false, bool>’
  338 |     template <typename T, if_floating_point<T> = true>
      |                                                  ^~~~
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:344:27: note: candidate: ‘template<class T, typename std::enable_if<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv< <template-parameter-1-1> >::type> >, std::is_convertible<T, QAnyStringView> >::value, bool>::type <anonymous> > QString QString::arg(const T&, int, QChar) const’
  344 |     [[nodiscard]] QString arg(const T &a, int fieldWidth = 0, QChar fillChar = u' ') const
      |                           ^~~
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:344:27: note:   candidate expects 3 arguments, 4 provided
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:364:5: note: candidate: ‘template<class ... Args> typename std::enable_if<((sizeof... (Args) >= 2) && conjunction_v<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv<Args>::type> >, std::is_convertible<Args, QAnyStringView> >...>), QString>::type QString::arg(Args&& ...) const’
  364 |     arg(Args &&...args) const
      |     ^~~
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:364:5: note:   template argument deduction/substitution failed:
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h: In substitution of ‘template<class ... Args> typename std::enable_if<((sizeof... (Args) >= 2) && conjunction_v<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv<Args>::type> >, std::is_convertible<Args, QAnyStringView> >...>), QString>::type QString::arg(Args&& ...) const [with Args = {const StepCore::Color&, int, int, QLatin1Char}]’:
/build/step-25.08.3/stepcore/types.h:41:37:   required from here
   41 |     return QStringLiteral("#%1").arg(v, 8, 16, QLatin1Char('0'));
      |                                     ^
/nix/store/6smmk0pkb5vl8hc1rx0x5qri1p91a8qy-qtbase-6.10.1/include/QtCore/qstring.h:364:5: error: no type named ‘type’ in ‘struct std::enable_if<false, QString>’
  364 |     arg(Args &&...args) const
      |     ^~~
```
### Additional context

For brevity, I've only included the first copy of the actual error the build reports. The error suggests to me that there was some Qt change that has caused this build issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.70, NixOS, 25.11 (Xantusia), 25.11.6074.fa56d7d6de78`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/i3irccvhpz0f4yzsiaccsq9gbpk7rwak-nixos-25.11.6074.fa56d7d6de78/nixos`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494262
