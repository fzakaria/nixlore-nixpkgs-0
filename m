From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: fix aapt errors in flake environments
Date: Tue, 16 Jun 2026 21:18:54 +0000
Message-ID: <528976.rc3424099107@nixpkgs.nixlore.dev>
In-Reply-To: <528976@nixpkgs.nixlore.dev>
References: <528976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528976#discussion_r3424099107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/versions/3_41/patches/gradle-wrapper-force-provided-binary.patch b/pkgs/development/compilers/flutter/versions/3_41/patches/gradle-wrapper-force-provided-binary.patch
> @@ -0,0 +1,17 @@
> [...]
> ++++ b/packages/flutter_tools/lib/src/android/gradle.dart
> +@@ -479,6 +479,11 @@ class AndroidGradleBuilder implements AndroidBuilder {
> +       return;
> +     }
> + 
> ++    // Force Gradle to use a custom `aapt2` binary, instead of letting it build its own.
> ++    options.add(
> ++      '-Pandroid.aapt2FromMavenOverride=${globals.platform.environment['NIX_AAPT2_BINARY_PATH']}',

Why not substitute the path in the patch to avoid expanding the wrapper more?
