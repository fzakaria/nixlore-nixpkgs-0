From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgrep: 1.2.6 -> 1.2.7
Date: Tue, 10 Nov 2026 15:12:14 +0000
Message-ID: <585042.c6771035202@nixpkgs.nixlore.dev>
In-Reply-To: <585042@nixpkgs.nixlore.dev>
References: <585042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585042#issuecomment-6771035202
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Erethon Sadly I have limited time for this package at the moment, feel free to commit to my branch if you have some time. I'll again what's wrong in the evening, if not, tomorrow.

I can't push to your branch as I don't have commit rights on nixpkgs. The suggestion from my previous review still stands and fixes the build, sqlite needs to be in `buildInputs`:
```
diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index e5962f24991e..5da653aae1ee 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -27,8 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {

   nativeBuildInputs = [
     pkg-config
-    sqlite
   ];
+  buildInputs = [ sqlite ];

   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
```

PS. Don't worry about when you have the time, I don't depend on the package, it's just a review I'm doing as part of ZHF.
