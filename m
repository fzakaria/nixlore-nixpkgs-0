From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Tue, 06 Oct 2026 00:20:11 +0000
Message-ID: <565702.rc4190235777@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.161ba1a623f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4190235777
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
> @@ -163,25 +201,58 @@ index b4fcfa8..79f4b99 100644
> [...]
> +--- a/Sources/SWBTaskConstruction/TaskProducers/BuildPhaseTaskProducers/ShellScriptTaskProducer.swift
> ++++ b/Sources/SWBTaskConstruction/TaskProducers/BuildPhaseTaskProducers/ShellScriptTaskProducer.swift
> +@@ -201,7 +201,7 @@ final class ShellScriptTaskProducer: PhasedTaskProducer, TaskProducer, ShellBase
> +         let ruleInfo = ["PhaseScriptExecution", shellScriptBuildPhase.name, scriptFilePath.str]
> +         // NOTE: We must escape the script path, as `/bin/sh -c` will reevaluate.
> +         let execDescription = "Run custom shell script '\(shellScriptBuildPhase.name)'"
> +-        let commandLine = ["/bin/sh", "-c", scriptFilePath.str.escaped]
> ++        let commandLine = ["@shell/bin/sh", "-c", scriptFilePath.str.escaped]

All the other hits of `@shell@/bin/sh` should be just `@shell@`, but also note this occurrence doesn't have the matching `@`.
