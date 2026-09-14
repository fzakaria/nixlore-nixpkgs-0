From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: server error after sending prompt
Date: Mon, 14 Sep 2026 17:02:14 +0000
Message-ID: <563241.c5667670049@nixpkgs.nixlore.dev>
In-Reply-To: <563241@nixpkgs.nixlore.dev>
References: <563241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563241#issuecomment-5667670049
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GPT-5.6-Sol led me to test disabling minification and/or splitting. Disabling the latter seems to fix it.

```diff
diff --git i/pkgs/by-name/op/opencode/package.nix w/pkgs/by-name/op/opencode/package.nix
index 316bd5233cbb..6f94dd5095b5 100644
--- i/pkgs/by-name/op/opencode/package.nix
+++ w/pkgs/by-name/op/opencode/package.nix
@@ -110,6 +110,10 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail \
         'if (item.os === process.platform && item.arch === process.arch && !item.abi)' \
         'if (false)'
+
+      # fix for bun 1.4.x
+      substituteInPlace packages/opencode/script/build.ts \
+        --replace-fail 'splitting: true,' 'splitting: false,'
     '';

   nativeBuildInputs = [
```

I did first try regenerating the node_modules hash. It doesn't seem to be necessary, but I thought it a sign that it did change.
