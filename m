From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.packagesFromDirectory`: restore `recurseIntoDirectory` argument
Date: Wed, 27 Aug 2025 07:49:14 +0000
Message-ID: <437251.c3227168780@nixpkgs.nixlore.dev>
In-Reply-To: <437251@nixpkgs.nixlore.dev>
References: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251#issuecomment-3227168780
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it a bit more, I don't think I understand your issue at all.

> However, the actual implementation as merged fully removed the ability to call packagesFromDirectoryRecursive without supplying newScope

That's not true. You don't have to provide `newScope`. The function won't throw if you don't (even through it looks like it at the first glance).

---

Using `lib.packagesFromDirectoryRecurisive` from master, and the test you are adding here with the following two changes:

1. Remove `recurseIntoDirectory`
2. Don't provide `newScope`

```diff
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 8d27880bed6a..1982fb141524 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -4377,12 +4377,8 @@ runTests {
             ]
           )
           (packagesFromDirectoryRecursive {
-            inherit (originalScope) callPackage newScope;
+            inherit (originalScope) callPackage;
             directory = ./packages-from-directory/non-scope;
-            # The `recurseIntoDirectory` argument is very important for the
-            # flexibility of the API. Do not remove it!
-            recurseIntoDirectory =
-              processDir: args: lib.recurseIntoAttrs (makeScope args.newScope (self: processDir args));
           });
       expected = lib.recurseIntoAttrs {
         a = "a from non-scope";
```

I get the following test result:

```nix
[
  {
    expected = {
      a = "a from non-scope";
      b = "b from non-scope";
      my-group = {
        b = "b from my-group, b from non-scope = b from original scope";
        recurseForDerivations = true;
      };
      recurseForDerivations = true;
    };
    name = "testPackagesFromDirectoryOneScope";
    result = {
      a = "a from non-scope";
      b = "b from non-scope";
      my-group = {
        b = "b from my-group, b from non-scope = b from original scope";
      };
    };
  }
]
```

Beside the `recurseForDerivation`, this seems to be what you would expect.

Could you provide a reproducer for the actual issue you are having?
