From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/i18n: unsupported locales detected: "C"
Date: Thu, 06 Nov 2025 13:39:51 +0000
Message-ID: <458078.c3497313548@nixpkgs.nixlore.dev>
In-Reply-To: <458078@nixpkgs.nixlore.dev>
References: <458078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458078#issuecomment-3497313548
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that simply `C` locale without `.UTF-8` is supposed to be supported? It doesn't appear in that list of locales. The following did work for me:

```diff
diff --git i/nixos/tests/i18n.nix w/nixos/tests/i18n.nix
index a0493b7c62f5..19bbe75bf918 100644
--- i/nixos/tests/i18n.nix
+++ w/nixos/tests/i18n.nix
@@ -38,6 +38,16 @@
         };
       };
     };
+    C_locale = {
+      i18n = {
+        defaultLocale = "en_US.UTF-8";
+        extraLocaleSettings = {
+          LC_COLLATE = "C.UTF-8";
+          LC_MESSAGES = "C.UTF-8";
+          LC_TIME = "C.UTF-8";
+        };
+      };
+    };
   };
   testScript = { nodes, ... }: "";
 }
```

And I think that you cannot use the `ANSI` character sets with it... It's just not part of that list.
