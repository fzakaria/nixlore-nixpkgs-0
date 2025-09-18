From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Thu, 18 Sep 2025 12:53:19 +0000
Message-ID: <440410.c3307293462@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3307293462
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did the same steps of verification, here's the result:

I looked at the diff of one of the `.hi` files. When I pretty print that with `ghc --show-iface` and then take the diff, I get something like this:

```
--- before.hi
+++ after.hi
│┄ Ordering differences only
@@ -600,15 +600,14 @@
        declaration docs:
          []
        arg docs:
          []
        documentation structure:
          re-exported module(s): [Text.XHtml.Transitional]
            [Text.XHtml.Strict.Attributes.base,
-            Text.XHtml.Transitional.Attributes.text,
             Text.XHtml.Strict.Elements.label,
             Text.XHtml.Extras.HotLink{Text.XHtml.Extras.HotLink,
                                       Text.XHtml.Extras.HotLink,
                                       Text.XHtml.Extras.hotLinkAttributes,
                                       Text.XHtml.Extras.hotLinkContents,
                                       Text.XHtml.Extras.hotLinkURL},
             Text.XHtml.Extras.URL{Text.XHtml.Extras.URL},
@@ -776,14 +775,15 @@
             Text.XHtml.Transitional.Attributes.olive,
             Text.XHtml.Transitional.Attributes.purple,
             Text.XHtml.Transitional.Attributes.red,
             Text.XHtml.Transitional.Attributes.silver,
             Text.XHtml.Transitional.Attributes.start,
             Text.XHtml.Transitional.Attributes.target,
             Text.XHtml.Transitional.Attributes.teal,
+            Text.XHtml.Transitional.Attributes.text,
             Text.XHtml.Transitional.Attributes.version,
             Text.XHtml.Transitional.Attributes.vlink,
             Text.XHtml.Transitional.Attributes.vspace,
             Text.XHtml.Transitional.Attributes.white,
             Text.XHtml.Transitional.Attributes.yellow,
             Text.XHtml.Transitional.Elements.applet,
             Text.XHtml.Transitional.Elements.basefont,
```

So this is only some ordering thing, and I would assume that the build with GHC 9.6.7 just fixed some ordering / possibly reproducibility issues.
