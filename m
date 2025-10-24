From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin.apple-source-releases: 15.2 -> 15.6
Date: Fri, 24 Oct 2025 00:52:43 +0000
Message-ID: <454402.rc2458198458@nixpkgs.nixlore.dev>
In-Reply-To: <454402.rc2455687706@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev> <454402.rc2455687706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402#discussion_r2458198458
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in
> @@ -86,6 +87,79 @@ lsl_dep = declare_dependency(
> [...]
> +        'mach_o/Fixups.cpp',
> +        'mach_o/FunctionStarts.cpp',
> +        'mach_o/FunctionVariants.cpp',
> +        'mach_o/GradedArchitectures.cpp',
> +        'mach_o/Header.cpp',
> +        'mach_o/Image.cpp',
> +        'mach_o/Instructions.cpp',
> +        # 'mach_o/LinkerOptimizationHints.cpp',

It’s excluded because it doesn’t compile. Searching the `apple-oss-distributions` org on GitHub returns only this line. I assume it’s defined in the ld-prime sources that are removed from dyld.
```
../mach_o/LinkerOptimizationHints.cpp:125:22: error: use of undeclared identifier 'lohErr'
```
