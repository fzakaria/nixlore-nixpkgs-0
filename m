From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README: Use one set of guidelines for pnames, attribute names and filenames
Date: Mon, 06 Apr 2026 13:35:28 +0000
Message-ID: <507275.patch.9aac5dfe5a56@nixpkgs.nixlore.dev>
In-Reply-To: <507275@nixpkgs.nixlore.dev>
References: <507275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507275/commits/9aac5dfe5a561ca3750683516e13b4d8626bc4e4
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal of this change is to hopefully make it easier for contributors
to follow Nixpkgs’s guidelines for naming packages.

Recently, I was confused by Nixpkgs’s guidelines for naming packages.
Before this change, the way that the guidelines were formatted made it
seem like there was only two guidelines that applied to pname values. It
turns out that there were more guidelines that applied to pname values,
they just weren’t in the section that talks about pname values [1].
Once I realized this, I started working on changing the guidelines to
make it more obvious which guidelines apply to pname values. While I was
working on that change, I started to wonder: Does it still make sense to
have different sets of guidelines for each of the three different types
of names?

Guidelines for naming packages were first added in
eb9ff07031d8b1845d6d84579d1b19481977e319. Here’s a snippet of text that
that commit added:

> <para>In Nixpkgs, there are generally three different names associated with a package:
>
> <itemizedlist>
>
>   <listitem><para>The <varname>name</varname> attribute of the
>   derivation (excluding the version part).  This is what most users
>   see, in particular when using
>   <command>nix-env</command>.</para></listitem>
>
>   <listitem><para>The variable name used for the instantiated package
>   in <filename>all-packages.nix</filename>, and when passing it as a
>   dependency to other functions.  This is what Nix expression authors
>   see.  It can also be used when installing using <command>nix-env
>   -iA</command>.</para></listitem>
>
>   <listitem><para>The filename for (the directory containing) the Nix
>   expression.</para></listitem>
>
> </itemizedlist>
>
> Most of the time, these are the same.  For instance, the package
> <literal>e2fsprogs</literal> has a <varname>name</varname> attribute
> <literal>"e2fsprogs-<replaceable>version</replaceable>"</literal>, is
> bound to the variable name <varname>e2fsprogs</varname> in
> <filename>all-packages.nix</filename>, and the Nix expression is in
> <filename>pkgs/os-specific/linux/e2fsprogs/default.nix</filename>.
> However, identifiers in the Nix language don’t allow certain
> characters (e.g. dashes), so sometimes a different variable name
> should be used.

The text added by that commit specifies different guidelines for each of
the three different types of names. When that commit was created in
2009, it made sense to have different guidelines for each of the three
different types of names:

• It made sense to have guidelines for the name attribute because
certain characters aren’t allowed to appear in name values [2].

• It also made sense to have guidelines for the variable name because
(as the above quote indicates) certain characters weren’t allowed to
appear in Nix variable names. The list of characters that weren’t
allowed in name values was not the same as the list of characters that
weren’t allowed in variable names. As a result, it made sense to have
different sets of guidelines for name values vs. variable names.

• The guidelines that were added in 2009 don’t have much to say about
filenames. This made sense because there were very few limitations when
it came to filenames. On UNIX(-like) systems, filenames are arbitrary
sequences of one or more bytes (but they can’t contain null bytes or
slash characters, and the filenames . and .. have special meanings) [3].
Apache Subversion added additional limitations because it stores
filenames as UTF-8 internally [4].

That being said, it’s now 2026, and things have changed. In the Nix
expression language, strings are arbitrary sequences of bytes [5] (but
they can’t contain null bytes [6]). Nixpkgs’s .editorconfig file
specifies that UTF-8 should be used for all .nix files so it’s safe to
assume that the values of strings should be UTF-8 encoded. In 2026, all
three of the different types of names are basically equivalent to Nix
strings. In other words, they are now (for the most part) all arbitrary
sequences of bytes that really ought to be UTF-8 encoded:

• Setting the name attribute directly is now discouraged. Instead,
contributors should set the pname and version attributes [7].
Additionally, pname values (and name values) are now automatically
sanitized [8]. This means that we should be able to use any arbitrary
string as a pname value.

• The guidelines no longer use the term “variable name”. Instead, they
describe the same thing using a different term: “attribute name”. As of
Nix version 1.0 (released 2012-05-11), you can use any arbitrary string
as an attribute name [9].

• Nixpkgs now uses Git instead of Apache Subversion. With Git, filenames
are arbitrary sequences of bytes (but they can’t contain null bytes).
While it is technically possible to use other character encodings, you
should almost always use UTF-8 for Git filenames [10].

Now that the limitations for the three different types of names are all
basically the same, I don’t think that it makes sense to have different
sets of guidelines for each of the different types of names. Also,
before this change, the set of guidelines that applied to each of the
three values was almost the same anyway [1]. This change gets rid of
the different sets of guidelines and replaces them with a single set of
guidelines that applies to all three of the different types of names.

This change also replaces “must” with “should” in two different places.
The word “must” made it sound like things would break if those
guidelines weren’t followed. The use of the word “should” makes it more
clear that those particular guidelines are strongly recommended but not
technically necessary.

[1]: <https://discourse.nixos.org/t/are-spaces-and-dots-supposed-to-be-allowed-in-pname-values/76661/9?u=jasonyundt>
[2]: <https://discourse.nixos.org/t/are-spaces-and-dots-supposed-to-be-allowed-in-pname-values/76661/6?u=jasonyundt>
[3]: <https://gitlab.freedesktop.org/FHS/fhs-spec/-/work_items/13>
[4]: <https://svnbook.red-bean.com/en/1.6/svn.advanced.l10n.html>
[5]: <https://nix.dev/manual/nix/2.34/language/types.html#type-string>
[6]: <https://github.com/NixOS/nix/issues/1307>
[7]: <https://github.com/NixOS/nixpkgs/issues/103997>
[8]: <https://github.com/NixOS/nixpkgs/pull/166383>
[9]: <https://nix.dev/manual/nix/2.34/release-notes/rl-1.0.html>
[10]: <https://git-scm.com/docs/git-commit-tree#_discussion>
---
 pkgs/README.md | 36 +++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 18fcbb2cd558..1c4024010d05 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -420,38 +420,36 @@ For instance, the package `e2fsprogs` has a `pname` attribute `"e2fsprogs"`, is
 
 Follow these guidelines:
 
-- For the `pname` attribute:
+- All three names (the `pname` value, the attribute name and the filename for the Nix expression) _should_ be the same.
 
-  - It _should_ be identical to the upstream package name.
+- All three names _should_ be identical to the upstream package name.
 
-  - It _must not_ contain uppercase letters.
+- All three names _should not_ contain uppercase letters.
 
-    Example: Use `"mplayer"` instead of `"MPlayer"`
+  Example: Use `"mplayer"` instead of `"MPlayer"`
 
-- For the package attribute name:
+- All three names _should_ be a valid identifier in Nix.
 
-  - It _must_ be a valid identifier in Nix.
+- If any of the names would otherwise begin with a digit, then that name _should_ be prefixed with an underscore.
+  Otherwise that name _should not_ be prefixed with an underscore.
 
-  - If the `pname` starts with a digit, the attribute name _should_ be prefixed with an underscore.
-    Otherwise the attribute name _should not_ be prefixed with an underscore.
+  Example: Use `_0ad` instead of `0ad`.
 
-    Example: The corresponding attribute name for `0ad` should be `_0ad`.
+- Hyphenated names _should_ be used instead of [snake case](https://en.wikipedia.org/wiki/Snake_case) or [camel case](https://en.wikipedia.org/wiki/Camel_case)
 
-  - New attribute names _should_ be the same as the value in `pname`.
+  Hyphenated names _should not_ be converted to snake case or camel case.
+  This was done historically, but is not necessary any more.
+  [The Nix language allows dashes in identifiers since 2012](https://github.com/NixOS/nix/commit/95c74eae269b2b9e4bc514581b5caa1d80b54acc).
 
-    Hyphenated names _should not_ be converted to [snake case](https://en.wikipedia.org/wiki/Snake_case) or [camel case](https://en.wikipedia.org/wiki/Camel_case).
-    This was done historically, but is not necessary any more.
-    [The Nix language allows dashes in identifiers since 2012](https://github.com/NixOS/nix/commit/95c74eae269b2b9e4bc514581b5caa1d80b54acc).
+- If there are multiple versions of a package, this _should_ be reflected in all three names.
 
-  - If there are multiple versions of a package, this _should_ be reflected in the attribute names in `all-packages.nix`.
+  Example: `json-c_0_9` and `json-c_0_11`
 
-    Example: `json-c_0_9` and `json-c_0_11`
+  If there is an obvious “default” version, make an extra attribute.
 
-    If there is an obvious “default” version, make an extra attribute.
+  Example: `json-c = json-c_0_9;`
 
-    Example: `json-c = json-c_0_9;`
-
-    See also [versioning][versioning].
+  See also [versioning][versioning].
 
 ## Versioning
 [versioning]: #versioning
