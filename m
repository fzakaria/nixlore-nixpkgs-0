From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Tue, 06 Oct 2026 00:18:46 +0000
Message-ID: <565702.rc4190227611@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4190227611
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
> @@ -77,21 +58,47 @@ index 070b5d3..47c7c3b 100644
> [...]
> +--- a/Sources/SWBCore/BuildRuleSet.swift
> ++++ b/Sources/SWBCore/BuildRuleSet.swift
> +@@ -160,7 +160,7 @@ extension Core {
> +         let shouldRunDuringInstallAPI = scope.evaluate(BuiltinMacros.APPLY_RULES_IN_INSTALLAPI)
> + 
> +         // FIXME: There needs to be a way to specify the interpreter
> +-        let action = BuildRuleScriptAction(guid: guid, name: name, interpreterPath: "/bin/sh", scriptSource: scriptContents, inputFiles: inputFiles, inputFileLists: inputFileLists, outputFiles: outputFiles, outputFileLists: outputFileLists, dependencyInfo: dependencyInfo, runOncePerArchitecture: runOncePerArchitecture, runDuringInstallAPI: shouldRunDuringInstallAPI, runDuringInstallHeaders: false)
> ++        let action = BuildRuleScriptAction(guid: guid, name: name, interpreterPath: "@shell@/bin/sh", scriptSource: scriptContents, inputFiles: inputFiles, inputFileLists: inputFileLists, outputFiles: outputFiles, outputFileLists: outputFileLists, dependencyInfo: dependencyInfo, runOncePerArchitecture: runOncePerArchitecture, runDuringInstallAPI: shouldRunDuringInstallAPI, runDuringInstallHeaders: false)

```shell
$ nix eval .\#legacyPackages.aarch64-darwin.stdenv.shell
"/nix/store/f0b9dbw2gl596cm03pvdsss72381qhlp-bash-5.3p15/bin/bash"
```
