From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.symbolic: 3.2.1 -> 3.2.2
Date: Tue, 17 Mar 2026 01:40:27 +0000
Message-ID: <481764.r3957719337@nixpkgs.nixlore.dev>
In-Reply-To: <481764@nixpkgs.nixlore.dev>
References: <481764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481764#pullrequestreview-3957719337
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Breaks during build or test.
```
Traceback (most recent call last):
  File "<stdin>", line 31, in octoutput
    pretty_ascii = sp.pretty(x, use_unicode=False)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/printer.py", line 408, in __call__
    return self.__wrapped__(*args, **kwargs)
           ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/pretty/pretty.py", line 2869, in pretty
    return pp.doprint(expr)
           ~~~~~~~~~~^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/pretty/pretty.py", line 66, in doprint
    return self._print(expr).render(**self._settings)
           ~~~~~~~~~~~^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/printer.py", line 332, in _print
    return printmethod(expr, **kwargs)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/pretty/pretty.py", line 1586, in _print_Function
    return self._helper_print_function(e.func, e.args, sort=sort, func_name=func_name, left=left, right=right)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/pretty/pretty.py", line 1625, in _helper_print_function
    prettyArgs = prettyForm(*self._print_seq(args, delimiter=delimiter).parens(
                             ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/pretty/pretty.py", line 2359, in _print_seq
    pform = self._print(item)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/printer.py", line 332, in _print
    return printmethod(expr, **kwargs)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/pretty/pretty.py", line 2121, in _print_Rational
    result = self.__print_numer_denom(expr.p, expr.q)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/pretty/pretty.py", line 2107, in __print_numer_denom
    return prettyForm(str(p))
                      ~~~^^^
ValueError: Exceeds the limit (4300 digits) for integer string conversion; use sys.set_int_max_str_digits() to increase the limit

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<stdin>", line 2, in <module>
    octoutput_drv(_outs)
    ~~~~~~~~~~~~~^^^^^^^
  File "<stdin>", line 12, in octoutput_drv
    octoutput(x, xroot)
    ~~~~~~~~~^^^^^^^^^^
  File "<stdin>", line 34, in octoutput
    pretty_ascii = str(x)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/core/_print_helpers.py", line 29, in __str__
    return sstr(self, order=None)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/printer.py", line 408, in __call__
    return self.__wrapped__(*args, **kwargs)
           ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/str.py", line 993, in sstr
    s = p.doprint(expr)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/printer.py", line 293, in doprint
    return self._str(self._print(expr))
                     ~~~~~~~~~~~^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/printer.py", line 332, in _print
    return printmethod(expr, **kwargs)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/str.py", line 162, in _print_Function
    return expr.func.__name__ + "(%s)" % self.stringify(expr.args, ", ")
                                         ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/str.py", line 42, in stringify
    return sep.join([self.parenthesize(item, level) for item in args])
                     ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/str.py", line 39, in parenthesize
    return self._print(item)
           ~~~~~~~~~~~^^^^^^
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/printer.py", line 332, in _print
    return printmethod(expr, **kwargs)
  File "/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/printing/str.py", line 680, in _print_Integer
    return str(expr.p)
ValueError: Exceeds the limit (4300 digits) for integer string conversion; use sys.set_int_max_str_digits() to increase the limit
/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/functions/elementary/exponential.py:87: SymPyDeprecationWarning:

Using non-Expr arguments in Mul is deprecated (in this case, one of
the arguments has type 'BooleanFalse').

If you really did intend to use a multiplication or addition operation with
this object, use the * or + operator instead.

See https://docs.sympy.org/latest/explanation/active-deprecations.html#non-expr-args-deprecated
for details.

This has been deprecated since SymPy version 1.7. It
will be removed in a future version of SymPy.

  return self.func(1), Mul(*self.args)
/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/functions/elementary/exponential.py:126: SymPyDeprecationWarning:

Using non-Expr arguments in Pow is deprecated (in this case, one of the
arguments is of type 'BooleanFalse').

If you really did intend to construct a power with this base, use the **
operator instead.

See https://docs.sympy.org/latest/explanation/active-deprecations.html#non-expr-args-deprecated
for details.

This has been deprecated since SymPy version 1.7. It
will be removed in a future version of SymPy.

  return Pow._eval_power(Pow(b, e, evaluate=False), other)
/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/matrices/dense.py:81: SymPyDeprecationWarning:

non-Expr objects in a Matrix is deprecated. Matrix represents
a mathematical matrix. To represent a container of non-numeric
entities, Use a list of lists, TableForm, NumPy array, or some
other data structure instead.

See https://docs.sympy.org/latest/explanation/active-deprecations.html#deprecated-non-expr-in-matrix
for details.

This has been deprecated since SymPy version 1.9. It
will be removed in a future version of SymPy.

  return Matrix(self)
/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/functions/elementary/miscellaneous.py:152: SymPyDeprecationWarning:

Using non-Expr arguments in Pow is deprecated (in this case, one of the
arguments is of type 'BooleanFalse').

If you really did intend to construct a power with this base, use the **
operator instead.

See https://docs.sympy.org/latest/explanation/active-deprecations.html#non-expr-args-deprecated
for details.

This has been deprecated since SymPy version 1.7. It
will be removed in a future version of SymPy.

  return Pow(arg, S.Half, evaluate=evaluate)
/nix/store/dkkyd7w9ryxm4zcji9z6g49z156qk2sg-python3-3.13.11-env/lib/python3.13/site-packages/sympy/matrices/repmatrix.py:907: SymPyDeprecationWarning:

non-Expr objects in a Matrix is deprecated. Matrix represents
a mathematical matrix. To represent a container of non-numeric
entities, Use a list of lists, TableForm, NumPy array, or some
other data structure instead.

See https://docs.sympy.org/latest/explanation/active-deprecations.html#deprecated-non-expr-in-matrix
for details.

This has been deprecated since SymPy version 1.9. It
will be removed in a future version of SymPy.

  self[i + rlo, j + clo] = value[i, j]
Traceback (most recent call last):
  File "<stdin>", line 4, in <module>
    _ins.append(AccumulationBounds(Integer(-1), Integer(1)))
                ^^^^^^^^^^^^^^^^^^
NameError: name 'AccumulationBounds' is not defined
Traceback (most recent call last):
  File "<stdin>", line 2, in <module>
    octoutput_drv(_outs)
    ~~~~~~~~~~~~~^^^^^^^
  File "<stdin>", line 12, in octoutput_drv
    octoutput(x, xroot)
    ~~~~~~~~~^^^^^^^^^^
  File "<stdin>", line 96, in octoutput
    raise ValueError("octoutput does not know how to export type " + str(type(x)))
ValueError: octoutput does not know how to export type <class 'type'>


<stdin-3018>:7: SymPyDeprecationWarning:

non-Expr objects in a Matrix is deprecated. Matrix represents
a mathematical matrix. To represent a container of non-numeric
entities, Use a list of lists, TableForm, NumPy array, or some
other data structure instead.

See https://docs.sympy.org/latest/explanation/active-deprecations.html#deprecated-non-expr-in-matrix
for details.

This has been deprecated since SymPy version 1.9. It
will be removed in a future version of SymPy.
```
