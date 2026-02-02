From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Mon, 02 Feb 2026 14:44:22 +0000
Message-ID: <466611.rc2754697789@nixpkgs.nixlore.dev>
In-Reply-To: <466611.patch.a7a968c9f9a5@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.patch.a7a968c9f9a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2754697789
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/skip-distributable.patch b/pkgs/by-name/pr/processing/skip-distributable.patch
> @@ -0,0 +1,24 @@
> +diff --git a/app/build.gradle.kts b/app/build.gradle.kts

@Stefterv Without this patch, the build fails since it somehow doesn't find the createDistributable task. Does this make any sense to you?

```
processing> Running phase: buildPhase
processing> +++ gradle createDistributable
...
processing> FAILURE: Build failed with an exception.
processing> 
processing> * Where:
processing> Build file '/build/source/app/build.gradle.kts' line: 536
processing> 
processing> * What went wrong:
processing> Could not create task ':app:zipDistributable'.
processing> > Task with name 'createDistributable' not found in project ':app'.
```

We don't need the zip distributable either way, but its built automatically as part of "gradle assemble/createDistributable". Here are some options:
* Figure out where that error comes from and fix it (and then build the zip distributable and throw it away)
* Use another command than `gradle assemble/createDistributable` that only builds required files (if that exists?)
* Keep this ugly patch in nixpkgs to skip the target
