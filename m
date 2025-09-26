From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libclang: add enableClangToolsExtra flag
Date: Fri, 26 Sep 2025 04:01:23 +0000
Message-ID: <446207.c3336692357@nixpkgs.nixlore.dev>
In-Reply-To: <446207@nixpkgs.nixlore.dev>
References: <446207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446207#issuecomment-3336692357
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if it’s a pain

clang-tools-extra doesn't have any of the `project_BUILT_STANDALONE` infra that lld/clang have; seems like it counts as a pain.

> Maybe an incremental step would be to disable building the tools in the first place when this flag is off

The diff in this PR should already disable them when that flag's false unless I messed it up. ~600 less build steps and the following files/folders are no longer installed:

```
-result-1-lib/lib/libclangApplyReplacements.a
-result-1-lib/lib/libclangChangeNamespace.a
-result-1-lib/lib/libclangDaemon.a
-result-1-lib/lib/libclangDaemonTweaks.a
-result-1-lib/lib/libclangdMain.a
-result-1-lib/lib/libclangDoc.a
-result-1-lib/lib/libclangDocSupport.a
-result-1-lib/lib/libclangdRemoteIndex.a
-result-1-lib/lib/libclangdSupport.a
-result-1-lib/lib/libclangIncludeCleaner.a
-result-1-lib/lib/libclangIncludeFixer.a
-result-1-lib/lib/libclangIncludeFixerPlugin.a
-result-1-lib/lib/libclangMove.a
-result-1-lib/lib/libclangQuery.a
-result-1-lib/lib/libclangReorderFields.a
-result-1-lib/lib/libclangTidy.a
-result-1-lib/lib/libclangTidyAbseilModule.a
-result-1-lib/lib/libclangTidyAlteraModule.a
-result-1-lib/lib/libclangTidyAndroidModule.a
-result-1-lib/lib/libclangTidyBoostModule.a
-result-1-lib/lib/libclangTidyBugproneModule.a
-result-1-lib/lib/libclangTidyCERTModule.a
-result-1-lib/lib/libclangTidyConcurrencyModule.a
-result-1-lib/lib/libclangTidyCppCoreGuidelinesModule.a
-result-1-lib/lib/libclangTidyDarwinModule.a
-result-1-lib/lib/libclangTidyFuchsiaModule.a
-result-1-lib/lib/libclangTidyGoogleModule.a
-result-1-lib/lib/libclangTidyHICPPModule.a
-result-1-lib/lib/libclangTidyLinuxKernelModule.a
-result-1-lib/lib/libclangTidyLLVMLibcModule.a
-result-1-lib/lib/libclangTidyLLVMModule.a
-result-1-lib/lib/libclangTidyMain.a
-result-1-lib/lib/libclangTidyMiscModule.a
-result-1-lib/lib/libclangTidyModernizeModule.a
-result-1-lib/lib/libclangTidyMPIModule.a
-result-1-lib/lib/libclangTidyObjCModule.a
-result-1-lib/lib/libclangTidyOpenMPModule.a
-result-1-lib/lib/libclangTidyPerformanceModule.a
-result-1-lib/lib/libclangTidyPlugin.a
-result-1-lib/lib/libclangTidyPortabilityModule.a
-result-1-lib/lib/libclangTidyReadabilityModule.a
-result-1-lib/lib/libclangTidyUtils.a
-result-1-lib/lib/libclangTidyZirconModule.a
-result-1-lib/lib/libfindAllSymbols.a
-result-2-dev/bin/clang-tidy-confusable-chars-gen
-result-2-dev/include/clang-tidy/
-result/bin/clang-apply-replacements
-result/bin/clang-change-namespace
-result/bin/clangd
-result/bin/clang-doc
-result/bin/clang-include-cleaner
-result/bin/clang-include-fixer
-result/bin/clang-move
-result/bin/clang-query
-result/bin/clang-reorder-fields
-result/bin/clang-tidy
-result/bin/find-all-symbols
-result/bin/modularize
-result/bin/pp-trace
-result/bin/run-clang-tidy
-result/share/clang/clang-include-fixer.el
-result/share/clang-doc/
```
