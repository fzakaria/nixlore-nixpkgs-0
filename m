From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Fri, 26 Sep 2025 17:29:53 +0000
Message-ID: <442841.rc2383023723@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2383023723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thumbor/package.nix b/pkgs/by-name/th/thumbor/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    repo = "thumbor";
> +    tag = version;
> +    hash = "sha256-Q1KVaF++Ds5r5L0bbJIHUNUf62nvS2qKrYRjaC3DKHs=";
> +
> +    # Fix fetch on Darwin. See https://github.com/thumbor/thumbor/pull/1754
> +    postFetch = ''
> +      rm "$out/tests/fixtures/images/alabama1_ap620é.jpg"
> +    '';

```suggestion
    # Fix fetch on Darwin. See https://github.com/thumbor/thumbor/pull/1754
    postFetch = ''
      rm "$out/tests/fixtures/images/alabama1_ap620é.jpg"
    '';
    hash = "sha256-JSqVfCupROgWwoOq3sgo1gE5hBpy5EtJzEv6LF7vm9A=";
```
I got this hash on darwin, so there is another file which is different?

The following diff produced the same hash for me but we would need to disable some tests.

```diff
diff --git a/pkgs/by-name/th/thumbor/package.nix b/pkgs/by-name/th/thumbor/package.nix
index 1215adb41f5c..44f735308d84 100644
--- a/pkgs/by-name/th/thumbor/package.nix
+++ b/pkgs/by-name/th/thumbor/package.nix
@@ -16,11 +16,11 @@
     owner = "thumbor";
     repo = "thumbor";
     tag = version;
-    hash = "sha256-Q1KVaF++Ds5r5L0bbJIHUNUf62nvS2qKrYRjaC3DKHs=";
+    hash = "sha256-ZuZmI1mvfQn3hkDa5qgfEguuXmPK8t5rJH9vnR95sHY=";

     # Fix fetch on Darwin. See https://github.com/thumbor/thumbor/pull/1754
     postFetch = ''
-      rm "$out/tests/fixtures/images/alabama1_ap620é.jpg"
+      rm $out/tests/fixtures/images/alabama1_ap620*.jpg
     '';
   };

```
