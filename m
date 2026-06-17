From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass: init at 14.2.0
Date: Wed, 17 Jun 2026 06:46:48 +0000
Message-ID: <442730.c4726847141@nixpkgs.nixlore.dev>
In-Reply-To: <442730@nixpkgs.nixlore.dev>
References: <442730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442730#issuecomment-4726847141
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like I'm running into #519801

```diff
diff --git a/pkgs/by-name/yo/yopass/package.nix b/pkgs/by-name/yo/yopass/package.nix
index e21ece296aed..187565d7dd24 100644
--- a/pkgs/by-name/yo/yopass/package.nix
+++ b/pkgs/by-name/yo/yopass/package.nix
@@ -30,6 +30,18 @@ buildGoModule (finalAttrs: {
     "cmd/yopass-server"
   ];
 
+  # Workaround for buildGoModule + __structuredAttrs: list attrs become bash
+  # arrays, so only the first element of subPackages / GOFLAGS is honored.
+  # Remove once https://github.com/NixOS/nixpkgs/issues/519801 is fixed
+  # upstream (subPackages fix in https://github.com/NixOS/nixpkgs/pull/519903).
+  preBuild = ''
+    subPackages="''${subPackages[*]}"
+    _goflags="''${GOFLAGS[*]}"
+    unset GOFLAGS
+    export GOFLAGS="$_goflags"
+    unset _goflags
+  '';
+
   checkFlags = [
     # Disable tests that require network access
     "-skip=TestSecretNotFoundError"
```

@ivarmedi : This was a bit more of a rabbit hole than I expected, I have also linked to the PR with the potential fix.

Can you apply this patch and run the `nixpkgs-review` again?
