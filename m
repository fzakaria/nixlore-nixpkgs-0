From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312.doc: fix builds with current Docutils and Sphinx
Date: Thu, 22 Oct 2026 14:05:39 +0000
Message-ID: <577397.patch.098163a0b15d@nixpkgs.nixlore.dev>
In-Reply-To: <577397@nixpkgs.nixlore.dev>
References: <577397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577397/commits/098163a0b15d1577250120c9d67a945d4a0b2eb0
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport CPython list parser and reStructuredText fixes, and use the rendered glossary fragment for compatibility with current Sphinx.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python/cpython/3.12/docutils-0.22.patch   | 168 ++++++++++++++++++
 .../python/cpython/3.12/sphinx-glossary.patch |  10 ++
 .../interpreters/python/cpython/default.nix   |   5 +
 3 files changed, 183 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/cpython/3.12/docutils-0.22.patch
 create mode 100644 pkgs/development/interpreters/python/cpython/3.12/sphinx-glossary.patch

diff --git a/pkgs/development/interpreters/python/cpython/3.12/docutils-0.22.patch b/pkgs/development/interpreters/python/cpython/3.12/docutils-0.22.patch
new file mode 100644
index 000000000000..5580078c507f
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/3.12/docutils-0.22.patch
@@ -0,0 +1,168 @@
+Backport https://github.com/python/cpython/pull/142056 for Docutils 0.22 compatibility.
+
+--- a/Doc/howto/functional.rst
++++ b/Doc/howto/functional.rst
+@@ -5,5 +5,5 @@
+ ********************************
+
+-:Author: A. M. Kuchling
++:Author: \A. M. Kuchling
+ :Release: 0.32
+
+--- a/Doc/library/decimal.rst
++++ b/Doc/library/decimal.rst
+@@ -2054,8 +2054,8 @@
+ -----------
+
+-Q. It is cumbersome to type ``decimal.Decimal('1234.5')``.  Is there a way to
++Q: It is cumbersome to type ``decimal.Decimal('1234.5')``.  Is there a way to
+ minimize typing when using the interactive interpreter?
+
+-A. Some users abbreviate the constructor to just a single letter:
++A: Some users abbreviate the constructor to just a single letter:
+
+    >>> D = decimal.Decimal
+@@ -2063,9 +2063,9 @@
+    Decimal('4.68')
+
+-Q. In a fixed-point application with two decimal places, some inputs have many
++Q: In a fixed-point application with two decimal places, some inputs have many
+ places and need to be rounded.  Others are not supposed to have excess digits
+ and need to be validated.  What methods should be used?
+
+-A. The :meth:`~Decimal.quantize` method rounds to a fixed number of decimal places. If
++A: The :meth:`~Decimal.quantize` method rounds to a fixed number of decimal places. If
+ the :const:`Inexact` trap is set, it is also useful for validation:
+
+@@ -2085,8 +2085,8 @@
+    Inexact: None
+
+-Q. Once I have valid two place inputs, how do I maintain that invariant
++Q: Once I have valid two place inputs, how do I maintain that invariant
+ throughout an application?
+
+-A. Some operations like addition, subtraction, and multiplication by an integer
++A: Some operations like addition, subtraction, and multiplication by an integer
+ will automatically preserve fixed point.  Others operations, like division and
+ non-integer multiplication, will change the number of decimal places and need to
+@@ -2120,10 +2120,10 @@
+     Decimal('0.03')
+
+-Q. There are many ways to express the same value.  The numbers ``200``,
++Q: There are many ways to express the same value.  The numbers ``200``,
+ ``200.000``, ``2E2``, and ``.02E+4`` all have the same value at
+ various precisions. Is there a way to transform them to a single recognizable
+ canonical value?
+
+-A. The :meth:`~Decimal.normalize` method maps all equivalent values to a single
++A: The :meth:`~Decimal.normalize` method maps all equivalent values to a single
+ representative:
+
+@@ -2132,7 +2132,7 @@
+    [Decimal('2E+2'), Decimal('2E+2'), Decimal('2E+2'), Decimal('2E+2')]
+
+-Q. When does rounding occur in a computation?
++Q: When does rounding occur in a computation?
+
+-A. It occurs *after* the computation.  The philosophy of the decimal
++A: It occurs *after* the computation.  The philosophy of the decimal
+ specification is that numbers are considered exact and are created
+ independent of the current context.  They can even have greater
+@@ -2152,8 +2152,8 @@
+    Decimal('3.1416')
+
+-Q. Some decimal values always print with exponential notation.  Is there a way
++Q: Some decimal values always print with exponential notation.  Is there a way
+ to get a non-exponential representation?
+
+-A. For some values, exponential notation is the only way to express the number
++A: For some values, exponential notation is the only way to express the number
+ of significant places in the coefficient.  For example, expressing
+ ``5.0E+3`` as ``5000`` keeps the value constant but cannot show the
+@@ -2170,7 +2170,7 @@
+     Decimal('5000')
+
+-Q. Is there a way to convert a regular float to a :class:`Decimal`?
++Q: Is there a way to convert a regular float to a :class:`Decimal`?
+
+-A. Yes, any binary floating-point number can be exactly expressed as a
++A: Yes, any binary floating-point number can be exactly expressed as a
+ Decimal though an exact conversion may take more precision than intuition would
+ suggest:
+@@ -2181,17 +2181,17 @@
+     Decimal('3.141592653589793115997963468544185161590576171875')
+
+-Q. Within a complex calculation, how can I make sure that I haven't gotten a
++Q: Within a complex calculation, how can I make sure that I haven't gotten a
+ spurious result because of insufficient precision or rounding anomalies.
+
+-A. The decimal module makes it easy to test results.  A best practice is to
++A: The decimal module makes it easy to test results.  A best practice is to
+ re-run calculations using greater precision and with various rounding modes.
+ Widely differing results indicate insufficient precision, rounding mode issues,
+ ill-conditioned inputs, or a numerically unstable algorithm.
+
+-Q. I noticed that context precision is applied to the results of operations but
++Q: I noticed that context precision is applied to the results of operations but
+ not to the inputs.  Is there anything to watch out for when mixing values of
+ different precisions?
+
+-A. Yes.  The principle is that all values are considered to be exact and so is
++A: Yes.  The principle is that all values are considered to be exact and so is
+ the arithmetic on those values.  Only the results are rounded.  The advantage
+ for inputs is that "what you type is what you get".  A disadvantage is that the
+@@ -2221,7 +2221,7 @@
+    Decimal('1.2345')
+
+-Q. Is the CPython implementation fast for large numbers?
++Q: Is the CPython implementation fast for large numbers?
+
+-A. Yes.  In the CPython and PyPy3 implementations, the C/CFFI versions of
++A: Yes.  In the CPython and PyPy3 implementations, the C/CFFI versions of
+ the decimal module integrate the high speed `libmpdec
+ <https://www.bytereef.org/mpdecimal/doc/libmpdec/index.html>`_ library for
+--- a/Doc/library/ssl.rst
++++ b/Doc/library/ssl.rst
+@@ -2695,14 +2695,14 @@
+
+    :rfc:`RFC 4086: Randomness Requirements for Security <4086>`
+-       Donald E., Jeffrey I. Schiller
++       Donald E. Eastlake, Jeffrey I. Schiller, Steve Crocker
+
+    :rfc:`RFC 5280: Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List (CRL) Profile <5280>`
+-       D. Cooper
++       David Cooper et al.
+
+    :rfc:`RFC 5246: The Transport Layer Security (TLS) Protocol Version 1.2 <5246>`
+-       T. Dierks et. al.
++       Tim Dierks and Eric Rescorla.
+
+    :rfc:`RFC 6066: Transport Layer Security (TLS) Extensions <6066>`
+-       D. Eastlake
++       Donald E. Eastlake
+
+    `IANA TLS: Transport Layer Security (TLS) Parameters <https://www.iana.org/assignments/tls-parameters/tls-parameters.xml>`_
+--- a/Doc/tools/extensions/pyspecific.py
++++ b/Doc/tools/extensions/pyspecific.py
+@@ -25,12 +25,4 @@
+ SOURCE_URI = 'https://github.com/python/cpython/tree/3.12/%s'
+
+-# monkey-patch reST parser to disable alphabetic and roman enumerated lists
+-from docutils.parsers.rst.states import Body
+-Body.enum.converters['loweralpha'] = \
+-    Body.enum.converters['upperalpha'] = \
+-    Body.enum.converters['lowerroman'] = \
+-    Body.enum.converters['upperroman'] = lambda x: None
+-
+-
+ class PyAwaitableMixin(object):
+     def handle_signature(self, sig, signode):
+--- a/Doc/whatsnew/3.4.rst
++++ b/Doc/whatsnew/3.4.rst
+@@ -3,5 +3,5 @@
+ ****************************
+
+-:Author: R. David Murray <rdmurray@bitdance.com> (Editor)
++:Author: \R. David Murray <rdmurray@bitdance.com> (Editor)
+
+ .. Rules for maintenance:
diff --git a/pkgs/development/interpreters/python/cpython/3.12/sphinx-glossary.patch b/pkgs/development/interpreters/python/cpython/3.12/sphinx-glossary.patch
new file mode 100644
index 000000000000..02c07232f2ff
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/3.12/sphinx-glossary.patch
@@ -0,0 +1,10 @@
+Use the rendered fragment, as in CPython 3.13, for Sphinx 9 compatibility.
+https://github.com/python/cpython/blob/3.13/Doc/tools/extensions/glossary_search.py
+
+--- a/Doc/tools/extensions/glossary_search.py
++++ b/Doc/tools/extensions/glossary_search.py
+@@ -40,3 +40,3 @@
+                 'title': term,
+-                'body': rendered['html_body'],
++                'body': rendered['fragment'],
+             }
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 81d7d51857f3..80decfdf7b11 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -821,6 +821,11 @@ stdenv.mkDerivation (finalAttrs: {
       inherit src;
       name = "python${pythonVersion}-${version}-doc";
 
+      patches = lib.optionals (pythonVersion == "3.12") [
+        ./3.12/docutils-0.22.patch
+        ./3.12/sphinx-glossary.patch
+      ];
+
       dontConfigure = true;
 
       dontBuild = true;
