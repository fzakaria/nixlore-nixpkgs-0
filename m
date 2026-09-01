From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Tue, 01 Sep 2026 14:14:26 +0000
Message-ID: <557475.c5495318060@nixpkgs.nixlore.dev>
In-Reply-To: <557475@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#issuecomment-5495318060
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get now. This should just be a normal cross-build (from x86_64-linux, NOT binfmt, actual cross-compiling).
```
got build log for '/nix/store/30zr9jqwhyp59ayi6cgj61jx3cmkx0k8-dotnet-stage0-vmr-8.0.30.drv' from 'daemon'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dlwh1l2xx9g4xac0w4li0fssnq3f2lis-v8.0.130.tar.gz
source root is dotnet-8.0.130
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1784860489 of file "dotnet-8.0.130/test/Microsoft.DotNet.SourceBuild.SmokeTests/assets/online.NuGet.Config"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/xdw521kzghmfbckp4gl9464yzklngjkm-fix-aspnetcore-portable-build.patch
patching file repo-projects/aspnetcore.proj
applying patch /nix/store/r59j46xbjxhzzs4n1v01805jad32ps3y-vmr-compiler-opt-v8.patch
patching file src/runtime/src/native/corehost/corehost.cpp
patching script interpreter paths in ./prep.sh ./eng/install-nuget-credprovider.sh ./eng/common/dotnet-install.sh ./eng/common/tools.sh ./eng/common/cross/build-rootfs.sh ./eng/common/cross/build-android-rootfs.sh ./eng/common/darc-init.sh ./eng/common/msbuild.sh ./eng/common/native/install-cmake-test.sh ./eng/common/native/common-library.sh ./eng/common/native/install-cmake.sh ./eng/common/internal-feed-operations.sh ./eng/common/pipeline-logging-functions.sh ./eng/common/init-tools-native.sh ./eng/common/cibuild.sh ./eng/common/build.sh ./src/razor/restore.sh ./src/razor/clean.sh ./src/razor/eng/scripts/ci-source-build.sh ./src/razor/eng/cibuild.sh ./src/razor/eng/common/dotnet-install.sh ./src/razor/eng/common/tools.sh ./src/razor/eng/common/cross/build-rootfs.sh ./src/razor/eng/common/cross/build-android-rootfs.sh ./src/razor/eng/common/darc-init.sh ./src/razor/eng/common/msbuild.sh ./src/razor/eng/common/native/install-cmake-test.sh ./src/razor/eng/common/native/common-library.sh ./src/razor/eng/common/native/install-cmake.sh ./src/razor/eng/common/internal-feed-operations.sh ./src/razor/eng/common/pipeline-logging-functions.sh ./src/razor/eng/common/init-tools-native.sh ./src/razor/eng/common/cibuild.sh ./src/razor/eng/common/build.sh ./src/razor/activate.sh ./src/razor/build.sh ./src/command-line-api/eng/common/dotnet-install.sh ./src/command-line-api/eng/common/darc-init.sh ./src/command-line-api/eng/common/msbuild.sh ./src/command-line-api/eng/common/cibuild.sh ./src/command-line-api/eng/common/build.sh ./src/command-line-api/build.sh ./src/nuget-client/eng/source-build/build.sh ./src/diagnostics/restore.sh ./src/diagnostics/dotnet.sh ./src/diagnostics/test.sh ./src/diagnostics/eng/native/version/copy_version_files.sh ./src/diagnostics/eng/native/generateversionscript.sh ./src/diagnostics/eng/native/genmoduleindex.sh ./src/diagnostics/eng/native/generateexportedsymbols.sh ./src/diagnostics/eng/native/build-commons.sh ./src/diagnostics/eng/native/gen-buildsys.sh ./src/diagnostics/eng/testassets/writexml.sh ./src/diagnostics/eng/testassets/writeall.sh ./src/diagnostics/eng/docker-build.sh ./src/diagnostics/eng/cibuild.sh ./src/diagnostics/eng/build.sh ./src/diagnostics/eng/common/dotnet-install.sh ./src/diagnostics/eng/common/msbuild.sh ./src/diagnostics/eng/common/cibuild.sh ./src/diagnostics/eng/common/build.sh ./src/diagnostics/documentation/building/ubuntu18.04/build-install-curl.sh ./src/diagnostics/documentation/lldb/centos7/build-install-lldb.sh ./src/diagnostics/documentation/lldb/fedora24/build-install-lldb.sh ./src/diagnostics/documentation/lldb/opensuse/build-install-lldb.sh ./src/diagnostics/src/SOS/lldbplugin.tests/testsos.sh ./src/diagnostics/src/tests/benchmarks/RunBenchmarks.sh ./src/diagnostics/src/Tools/dotnet-trace/build.sh ./src/diagnostics/src/Tools/dotnet-trace/run.sh ./src/diagnostics/build.sh ./src/msbuild/eng/cibuild_bootstrapped_msbuild.sh ./src/msbuild/eng/common/dotnet-install.sh ./src/msbuild/eng/common/tools.sh ./src/msbuild/eng/common/cross/build-rootfs.sh ./src/msbuild/eng/common/cross/build-android-rootfs.sh ./src/msbuild/eng/common/darc-init.sh ./src/msbuild/eng/common/msbuild.sh ./src/msbuild/eng/common/native/install-cmake-test.sh ./src/msbuild/eng/common/native/common-library.sh ./src/msbuild/eng/common/native/install-cmake.sh ./src/msbuild/eng/common/internal-feed-operations.sh ./src/msbuild/eng/common/pipeline-logging-functions.sh ./src/msbuild/eng/common/init-tools-native.sh ./src/msbuild/eng/common/cibuild.sh ./src/msbuild/eng/common/build.sh ./src/msbuild/build.sh ./src/xdt/eng/common/dotnet-install.sh ./src/xdt/eng/common/tools.sh ./src/xdt/eng/common/cross/armel/tizen-fetch.sh ./src/xdt/eng/common/cross/armel/tizen-build-rootfs.sh ./src/xdt/eng/common/cross/build-rootfs.sh ./src/xdt/eng/common/cross/build-android-rootfs.sh ./src/xdt/eng/common/darc-init.sh ./src/xdt/eng/common/msbuild.sh ./src/xdt/eng/common/native/install-cmake-test.sh ./src/xdt/eng/common/native/common-library.sh ./src/xdt/eng/common/native/install-cmake.sh ./src/xdt/eng/common/internal-feed-operations.sh ./src/xdt/eng/common/pipeline-logging-functions.sh ./src/xdt/eng/common/init-tools-native.sh ./src/xdt/eng/common/cibuild.sh ./src/xdt/eng/common/build.sh ./src/xdt/build.sh ./src/xliff-tasks/eng/common/dotnet-install.sh ./src/xliff-tasks/eng/common/tools.sh ./src/xliff-tasks/eng/common/cross/build-rootfs.sh ./src/xliff-tasks/eng/common/cross/build-android-rootfs.sh ./src/xliff-tasks/eng/common/darc-init.sh ./src/xliff-tasks/eng/common/msbuild.sh ./src/xliff-tasks/eng/common/native/install-cmake-test.sh ./src/xliff-tasks/eng/common/native/common-library.sh ./src/xliff-tasks/eng/common/native/install-cmake.sh ./src/xliff-tasks/eng/common/internal-feed-operations.sh ./src/xliff-tasks/eng/common/pipeline-logging-functions.sh ./src/xliff-tasks/eng/common/init-tools-native.sh ./src/xliff-tasks/eng/common/cibuild.sh ./src/xliff-tasks/eng/common/build.sh ./src/xliff-tasks/build.sh ./src/roslyn/restore.sh ./src/roslyn/test.sh ./src/roslyn/eng/evaluate-changed-paths.sh ./src/roslyn/eng/prepare-tests.sh ./src/roslyn/eng/cibuild.sh ./src/roslyn/eng/build.sh ./src/roslyn/eng/common/dotnet-install.sh ./src/roslyn/eng/common/tools.sh ./src/roslyn/eng/common/cross/build-rootfs.sh ./src/roslyn/eng/common/cross/build-android-rootfs.sh ./src/roslyn/eng/common/darc-init.sh ./src/roslyn/eng/common/msbuild.sh ./src/roslyn/eng/common/native/install-cmake-test.sh ./src/roslyn/eng/common/native/common-library.sh ./src/roslyn/eng/common/native/install-cmake.sh ./src/roslyn/eng/common/internal-feed-operations.sh ./src/roslyn/eng/common/pipeline-logging-functions.sh ./src/roslyn/eng/common/init-tools-native.sh ./src/roslyn/eng/common/cibuild.sh ./src/roslyn/eng/common/build.sh ./src/roslyn/build.sh ./src/aspnetcore/restore.sh ./src/aspnetcore/clean.sh ./src/aspnetcore/eng/helix/content/installnode.sh ./src/aspnetcore/eng/helix/content/installjdk.sh ./src/aspnetcore/eng/scripts/upload-cores.sh ./src/aspnetcore/eng/scripts/install-nginx.sh ./src/aspnetcore/eng/scripts/prepare-sourcebuild-globaljson.sh ./src/aspnetcore/eng/scripts/KillProcesses.sh ./src/aspnetcore/eng/configure-toolset.sh ./src/aspnetcore/eng/build.sh ./src/aspnetcore/eng/common/dotnet-install.sh ./src/aspnetcore/eng/common/tools.sh ./src/aspnetcore/eng/common/cross/build-rootfs.sh ./src/aspnetcore/eng/common/cross/build-android-rootfs.sh ./src/aspnetcore/eng/common/darc-init.sh ./src/aspnetcore/eng/common/msbuild.sh ./src/aspnetcore/eng/common/native/install-cmake-test.sh ./src/aspnetcore/eng/common/native/common-library.sh ./src/aspnetcore/eng/common/native/install-cmake.sh ./src/aspnetcore/eng/common/internal-feed-operations.sh ./src/aspnetcore/eng/common/pipeline-logging-functions.sh ./src/aspnetcore/eng/common/SetupNugetSources.sh ./src/aspnetcore/eng/common/init-tools-native.sh ./src/aspnetcore/eng/common/cibuild.sh ./src/aspnetcore/eng/common/build.sh ./src/aspnetcore/startvscode.sh ./src/aspnetcore/dockerbuild.sh ./src/aspnetcore/src/Analyzers/build.sh ./src/aspnetcore/src/SiteExtensions/build.sh ./src/aspnetcore/src/Framework/build.sh ./src/aspnetcore/src/Caching/startvscode.sh ./src/aspnetcore/src/Caching/build.sh ./src/aspnetcore/src/Security/build.sh ./src/aspnetcore/src/Mvc/startvscode.sh ./src/aspnetcore/src/Mvc/build.sh ./src/aspnetcore/src/Logging.AzureAppServices/build.sh ./src/aspnetcore/src/Installers/Debian/tools/setup/test_setup.sh ./src/aspnetcore/src/Installers/Debian/tools/setup/build_setup.sh ./src/aspnetcore/src/Installers/Debian/tools/test.sh ./src/aspnetcore/src/Installers/Debian/tools/scripts/debian_build_lib.sh ./src/aspnetcore/src/Installers/Debian/tools/test/test_assets/test_package_layout/package_root/test_called.sh ./src/aspnetcore/src/Installers/Debian/tools/test/test_assets/test_package_layout/package_root/path_relative_to_package_root/test_exe.sh ./src/aspnetcore/src/Installers/Debian/tools/build.sh ./src/aspnetcore/src/Shared/TestCertificates/make-test-certs.sh ./src/aspnetcore/src/Shared/runtime/CopyToAspNetCore.sh ./src/aspnetcore/src/Shared/runtime/CopyToRuntime.sh ./src/aspnetcore/src/Shared/build.sh ./src/aspnetcore/src/Features/JsonPatch/build.sh ./src/aspnetcore/src/Antiforgery/startvscode.sh ./src/aspnetcore/src/Antiforgery/build.sh ./src/aspnetcore/src/Testing/build.sh ./src/aspnetcore/src/Http/build.sh ./src/aspnetcore/src/FileProviders/Manifest.MSBuildTask/build.sh ./src/aspnetcore/src/FileProviders/Embedded/build.sh ./src/aspnetcore/src/Components/benchmarkapps/Wasm.Performance/exec.sh ./src/aspnetcore/src/Components/startvscode.sh ./src/aspnetcore/src/Components/build.sh ./src/aspnetcore/src/HealthChecks/build.sh ./src/aspnetcore/src/Grpc/build.sh ./src/aspnetcore/src/DefaultBuilder/build.sh ./src/aspnetcore/src/Razor/startvscode.sh ./src/aspnetcore/src/Razor/build.sh ./src/aspnetcore/src/Middleware/WebSockets/setup-wstest.sh ./src/aspnetcore/src/Middleware/build.sh ./src/aspnetcore/src/JSInterop/build.sh ./src/aspnetcore/src/ObjectPool/build.sh ./src/aspnetcore/src/Tools/build.sh ./src/aspnetcore/src/ProjectTemplates/build.sh ./src/aspnetcore/src/WebEncoders/build.sh ./src/aspnetcore/src/Localization/build.sh ./src/aspnetcore/src/SignalR/build.sh ./src/aspnetcore/src/Hosting/build.sh ./src/aspnetcore/src/Identity/build.sh ./src/aspnetcore/src/Html.Abstractions/build.sh ./src/aspnetcore/src/HttpClientFactory/build.sh ./src/aspnetcore/src/Servers/Kestrel/build.sh ./src/aspnetcore/src/Servers/build.sh ./src/aspnetcore/src/OpenApi/build.sh ./src/aspnetcore/src/DataProtection/startvscode.sh ./src/aspnetcore/src/DataProtection/build.sh ./src/aspnetcore/src/Configuration.KeyPerFile/build.sh ./src/aspnetcore/src/Azure/startvscode.sh ./src/aspnetcore/src/Azure/build.sh ./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/unity_requestlicense.sh ./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/test.sh ./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/unity_applylicense.sh ./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/copy_assets.sh ./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/build.sh ./src/templating/eng/SearchCache/InstallAzureCLI.sh ./src/templating/eng/common/dotnet-install.sh ./src/templating/eng/common/tools.sh ./src/templating/eng/common/cross/build-rootfs.sh ./src/templating/eng/common/cross/build-android-rootfs.sh ./src/templating/eng/common/darc-init.sh ./src/templating/eng/common/msbuild.sh ./src/templating/eng/common/native/install-cmake-test.sh ./src/templating/eng/common/native/common-library.sh ./src/templating/eng/common/native/install-cmake.sh ./src/templating/eng/common/internal-feed-operations.sh ./src/templating/eng/common/pipeline-logging-functions.sh ./src/templating/eng/common/init-tools-native.sh ./src/templating/eng/common/cibuild.sh ./src/templating/eng/common/build.sh ./src/templating/build.sh ./src/arcade/restore.sh ./src/arcade/test.sh ./src/arcade/eng/common/dotnet-install.sh ./src/arcade/eng/common/generate-sbom-prep.sh ./src/arcade/eng/common/tools.sh ./src/arcade/eng/common/cross/tizen-fetch.sh ./src/arcade/eng/common/cross/tizen-build-rootfs.sh ./src/arcade/eng/common/cross/build-rootfs.sh ./src/arcade/eng/common/cross/build-android-rootfs.sh ./src/arcade/eng/common/darc-init.sh ./src/arcade/eng/common/msbuild.sh ./src/arcade/eng/common/native/install-cmake-test.sh ./src/arcade/eng/common/native/common-library.sh ./src/arcade/eng/common/native/install-cmake.sh ./src/arcade/eng/common/internal-feed-operations.sh ./src/arcade/eng/common/pipeline-logging-functions.sh ./src/arcade/eng/common/SetupNugetSources.sh ./src/arcade/eng/common/init-tools-native.sh ./src/arcade/eng/common/cibuild.sh ./src/arcade/eng/common/build.sh ./src/arcade/src/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/git-clone-to-dir.sh ./src/arcade/build.sh ./src/roslyn-analyzers/restore.sh ./src/roslyn-analyzers/test.sh ./src/roslyn-analyzers/eng/common/dotnet-install.sh ./src/roslyn-analyzers/eng/common/cibuild.sh ./src/roslyn-analyzers/eng/common/build.sh ./src/roslyn-analyzers/build.sh ./src/sdk/restore.sh ./src/sdk/test.sh ./src/sdk/eng/dogfood.sh ./src/sdk/eng/common/dotnet-install.sh ./src/sdk/eng/common/tools.sh ./src/sdk/eng/common/cross/build-rootfs.sh ./src/sdk/eng/common/cross/build-android-rootfs.sh ./src/sdk/eng/common/darc-init.sh ./src/sdk/eng/common/msbuild.sh ./src/sdk/eng/common/native/install-cmake-test.sh ./src/sdk/eng/common/native/common-library.sh ./src/sdk/eng/common/native/install-cmake.sh ./src/sdk/eng/common/internal-feed-operations.sh ./src/sdk/eng/common/pipeline-logging-functions.sh ./src/sdk/eng/common/init-tools-native.sh ./src/sdk/eng/common/cibuild.sh ./src/sdk/eng/common/build.sh ./src/sdk/documentation/manpages/tool/run_docker.sh ./src/sdk/documentation/manpages/tool/update-man-pages.sh ./src/sdk/build.sh ./src/vstest/restore.sh ./src/vstest/test.sh ./src/vstest/eng/common/dotnet-install.sh ./src/vstest/eng/common/build.sh ./src/vstest/build.sh ./src/format/restore.sh ./src/format/test.sh ./src/format/eng/common/dotnet-install.sh ./src/format/eng/common/tools.sh ./src/format/eng/common/cross/build-rootfs.sh ./src/format/eng/common/cross/build-android-rootfs.sh ./src/format/eng/common/darc-init.sh ./src/format/eng/common/msbuild.sh ./src/format/eng/common/native/install-cmake-test.sh ./src/format/eng/common/native/common-library.sh ./src/format/eng/common/native/install-cmake.sh ./src/format/eng/common/internal-feed-operations.sh ./src/format/eng/common/pipeline-logging-functions.sh ./src/format/eng/common/init-tools-native.sh ./src/format/eng/common/cibuild.sh ./src/format/eng/common/build.sh ./src/format/.devcontainer/scripts/container-creation.sh ./src/format/build.sh ./src/emsdk/eng/clang-wrapper.sh ./src/emsdk/eng/build.sh ./src/emsdk/eng/common/dotnet-install.sh ./src/emsdk/eng/common/tools.sh ./src/emsdk/eng/common/cross/build-rootfs.sh ./src/emsdk/eng/common/cross/build-android-rootfs.sh ./src/emsdk/eng/common/darc-init.sh ./src/emsdk/eng/common/msbuild.sh ./src/emsdk/eng/common/native/install-cmake-test.sh ./src/emsdk/eng/common/native/common-library.sh ./src/emsdk/eng/common/native/install-cmake.sh ./src/emsdk/eng/common/internal-feed-operations.sh ./src/emsdk/eng/common/pipeline-logging-functions.sh ./src/emsdk/eng/common/SetupNugetSources.sh ./src/emsdk/eng/common/init-tools-native.sh ./src/emsdk/eng/common/cibuild.sh ./src/emsdk/eng/common/build.sh ./src/emsdk/bazel/emscripten_toolchain/emcc.sh ./src/emsdk/bazel/emscripten_toolchain/emar.sh ./src/emsdk/bazel/emscripten_toolchain/emcc_link.sh ./src/emsdk/bazel/emscripten_toolchain/env.sh ./src/emsdk/scripts/update_bazel_workspace.sh ./src/emsdk/test/test.sh ./src/emsdk/test/test_source_env.sh ./src/emsdk/test/test_bazel_mac.sh ./src/emsdk/test/test_bazel.sh ./src/emsdk/build.sh ./src/deployment-tools/eng/build.sh ./src/deployment-tools/eng/common/dotnet-install.sh ./src/deployment-tools/eng/common/build.sh ./src/deployment-tools/build.sh ./src/symreader/restore.sh ./src/symreader/test.sh ./src/symreader/eng/common/dotnet-install.sh ./src/symreader/eng/common/darc-init.sh ./src/symreader/eng/common/msbuild.sh ./src/symreader/eng/common/cibuild.sh ./src/symreader/eng/common/build.sh ./src/symreader/build.sh ./src/aspire/dotnet.sh ./src/aspire/eng/build.sh ./src/aspire/eng/common/dotnet-install.sh ./src/aspire/eng/common/generate-sbom-prep.sh ./src/aspire/eng/common/tools.sh ./src/aspire/eng/common/cross/tizen-fetch.sh ./src/aspire/eng/common/cross/tizen-build-rootfs.sh ./src/aspire/eng/common/cross/build-rootfs.sh ./src/aspire/eng/common/cross/build-android-rootfs.sh ./src/aspire/eng/common/darc-init.sh ./src/aspire/eng/common/msbuild.sh ./src/aspire/eng/common/native/install-cmake-test.sh ./src/aspire/eng/common/native/init-compiler.sh ./src/aspire/eng/common/native/init-os-and-arch.sh ./src/aspire/eng/common/native/common-library.sh ./src/aspire/eng/common/native/init-distro-rid.sh ./src/aspire/eng/common/native/install-cmake.sh ./src/aspire/eng/common/internal-feed-operations.sh ./src/aspire/eng/common/pipeline-logging-functions.sh ./src/aspire/eng/common/SetupNugetSources.sh ./src/aspire/eng/common/init-tools-native.sh ./src/aspire/eng/common/cibuild.sh ./src/aspire/eng/common/build.sh ./src/aspire/build.sh ./src/source-build-assets/test.sh ./src/source-build-assets/clean.sh ./src/source-build-assets/eng/common/dotnet-install.sh ./src/source-build-assets/eng/common/tools.sh ./src/source-build-assets/eng/common/cross/build-rootfs.sh ./src/source-build-assets/eng/common/cross/build-android-rootfs.sh ./src/source-build-assets/eng/common/darc-init.sh ./src/source-build-assets/eng/common/msbuild.sh ./src/source-build-assets/eng/common/native/install-cmake-test.sh ./src/source-build-assets/eng/common/native/common-library.sh ./src/source-build-assets/eng/common/native/install-cmake.sh ./src/source-build-assets/eng/common/internal-feed-operations.sh ./src/source-build-assets/eng/common/pipeline-logging-functions.sh ./src/source-build-assets/eng/common/init-tools-native.sh ./src/source-build-assets/eng/common/cibuild.sh ./src/source-build-assets/eng/common/build.sh ./src/source-build-assets/src/targetPacks/build-il.sh ./src/source-build-assets/generate.sh ./src/source-build-assets/build.sh ./src/runtime/dotnet.sh ./src/runtime/eng/install-nuget-credprovider-then-msbuild.sh ./src/runtime/eng/testing/BionicRunOnDevice.sh ./src/runtime/eng/testing/performance/create-provisioning-profile.sh ./src/runtime/eng/testing/performance/performance-setup.sh ./src/runtime/eng/docker/build-docker-sdk.sh ./src/runtime/eng/formatting/download-tools.sh ./src/runtime/eng/formatting/format.sh ./src/runtime/eng/pipelines/evaluate-changed-paths.sh ./src/runtime/eng/pipelines/evaluate-changed-darc-deps.sh ./src/runtime/eng/install-nuget-credprovider-then-build.sh ./src/runtime/eng/native/version/copy_version_files.sh ./src/runtime/eng/native/generateversionscript.sh ./src/runtime/eng/native/genmoduleindex.sh ./src/runtime/eng/native/generateexportedsymbols.sh ./src/runtime/eng/native/build-commons.sh ./src/runtime/eng/native/gen-buildsys.sh ./src/runtime/eng/install-native-dependencies.sh ./src/runtime/eng/install-nuget-credprovider.sh ./src/runtime/eng/build.sh ./src/runtime/eng/common/dotnet-install.sh ./src/runtime/eng/common/tools.sh ./src/runtime/eng/common/cross/tizen-fetch.sh ./src/runtime/eng/common/cross/tizen-build-rootfs.sh ./src/runtime/eng/common/cross/build-rootfs.sh ./src/runtime/eng/common/cross/build-android-rootfs.sh ./src/runtime/eng/common/darc-init.sh ./src/runtime/eng/common/msbuild.sh ./src/runtime/eng/common/native/install-cmake-test.sh ./src/runtime/eng/common/native/common-library.sh ./src/runtime/eng/common/native/install-cmake.sh ./src/runtime/eng/common/internal-feed-operations.sh ./src/runtime/eng/common/pipeline-logging-functions.sh ./src/runtime/eng/common/init-tools-native.sh ./src/runtime/eng/common/cibuild.sh ./src/runtime/eng/common/build.sh ./src/runtime/src/tools/illink/test/Mono.Linker.Tests.Cases/Symbols/Dependencies/LibraryWithMdb/compile.sh ./src/runtime/src/tests/baseservices/TieredCompilation/RunBasicTestWithMcj.sh ./src/runtime/src/tests/runtesttilstable.sh ./src/runtime/src/tests/Common/scripts/run-gc-reliability-framework.sh ./src/runtime/src/tests/Common/scripts/nativeaottest.sh ./src/runtime/src/tests/Common/scripts/runincontext.sh ./src/runtime/src/tests/Common/scripts/bringup_runtest.sh ./src/runtime/src/tests/runparallel.sh ./src/runtime/src/tests/build.sh ./src/runtime/src/tests/run.sh ./src/runtime/src/coreclr/tools/Common/JitInterface/ThunkGenerator/gen.sh ./src/runtime/src/coreclr/build-runtime.sh ./src/runtime/src/coreclr/enablesanitizers.sh ./src/runtime/src/coreclr/nativeresources/processrc.sh ./src/runtime/src/coreclr/_build-commons.sh ./src/runtime/src/coreclr/run-cppcheck.sh ./src/runtime/src/coreclr/debug/ee/amd64/gen_amd64InstrDecode/createTables.sh ./src/runtime/src/coreclr/generateredefinesfile.sh ./src/runtime/src/coreclr/pal/tools/setup-ubuntuvm.sh ./src/runtime/src/coreclr/pal/tools/gen-dactable-rva.sh ./src/runtime/src/coreclr/pal/tools/preptests.sh ./src/runtime/src/coreclr/pal/tools/smarty.sh ./src/runtime/src/coreclr/pal/tests/palsuite/runpaltests.sh ./src/runtime/src/libraries/System.Net.Security/tests/StressTests/SslStress/build-local.sh ./src/runtime/src/libraries/System.Net.Security/tests/StressTests/SslStress/entrypoint.sh ./src/runtime/src/libraries/System.Net.Security/tests/StressTests/SslStress/run-docker-compose.sh ./src/runtime/src/libraries/System.Net.Http/tests/StressTests/HttpStress/build-local.sh ./src/runtime/src/libraries/System.Net.Http/tests/StressTests/HttpStress/entrypoint.sh ./src/runtime/src/libraries/System.Net.Http/tests/StressTests/HttpStress/run-docker-compose.sh ./src/runtime/src/libraries/System.Security.Cryptography/tests/osslplugins/test.sh ./src/runtime/src/libraries/System.Security.Cryptography/tests/osslplugins/install-engine.sh ./src/runtime/src/libraries/System.Security.Cryptography/tests/osslplugins/build.sh ./src/runtime/src/libraries/Common/tests/System/Net/StressTests/build-local.sh ./src/runtime/src/libraries/Common/tests/System/Net/StressTests/run-docker-compose.sh ./src/runtime/src/native/external/brotli/fuzz/test_fuzzer.sh ./src/runtime/src/native/external/libunwind/scripts/kernel-diff.sh ./src/runtime/src/native/libs/build-native.sh ./src/runtime/src/native/libs/build-local.sh ./src/runtime/src/native/libs/verify-entrypoints.sh ./src/runtime/src/native/libs/verify-so.sh ./src/runtime/src/native/corehost/build.sh ./src/runtime/src/mono/mono/tests/array-coop-int.sh ./src/runtime/src/mono/mono/tests/verifier/make_ctor_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_stelem_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_stack_0_pop_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_invalid_ret_type.sh ./src/runtime/src/mono/mono/tests/verifier/make_localloc_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_ldobj_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_branch_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_call_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_ret_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_self_nested_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_stack_1_pop_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_ldtoken_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_ldlen_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_type_visibility_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_ldelema_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_store_indirect_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_tail_call_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_cpobj_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_generic_argument_constraints_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_il_overflow_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_ldftn_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_double_nesting_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_obj_store_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_newarr_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_bad_op_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_bin_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_ldvirtftn_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_tests.sh ./src/runtime/src/mono/mono/tests/verifier/make_overlapped_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_newobj_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_stack_0_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_cast_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_sizeof_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_mkrefany.sh ./src/runtime/src/mono/mono/tests/verifier/make_field_store_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_method_constraint_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_load_indirect_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_ldelem_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_nested_access_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_store_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_unbox_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_access_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_exception_branch_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_endfinally_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_exception_overlap_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_leave_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_bool_branch_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_switch_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_throw_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_initobj_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_unary_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_type_constraint_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_constrained_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_stobj_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_cmmp_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_endfilter_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_delegate_compat_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_field_valuetype_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_cross_nested_access_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_prefix_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_delegate_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_unbox_any_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_boxed_genarg_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_load_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_stack_merge_test.sh ./src/runtime/src/mono/mono/tests/verifier/make_rethrow_test.sh ./src/runtime/src/mono/mono/tests/array-coop-smallvt.sh ./src/runtime/src/mono/mono/tests/array-coop-bigvt.sh ./src/runtime/src/mono/mono/arch/arm/vfpops.sh ./src/runtime/src/mono/mono/arch/arm/dpiops.sh ./src/runtime/src/mono/mono/arch/riscv/riscv-codegen-test.sh ./src/runtime/.devcontainer/scripts/onCreateCommand.sh ./src/runtime/.devcontainer/scripts/postCreateCommand.sh ./src/runtime/build.sh ./src/source-build-externals/extract-patches.sh ./src/source-build-externals/clean.sh ./src/source-build-externals/eng/git-clone-to-dir.sh ./src/source-build-externals/eng/common/dotnet-install.sh ./src/source-build-externals/eng/common/tools.sh ./src/source-build-externals/eng/common/cross/build-rootfs.sh ./src/source-build-externals/eng/common/cross/build-android-rootfs.sh ./src/source-build-externals/eng/common/darc-init.sh ./src/source-build-externals/eng/common/msbuild.sh ./src/source-build-externals/eng/common/native/install-cmake-test.sh ./src/source-build-externals/eng/common/native/common-library.sh ./src/source-build-externals/eng/common/native/install-cmake.sh ./src/source-build-externals/eng/common/internal-feed-operations.sh ./src/source-build-externals/eng/common/pipeline-logging-functions.sh ./src/source-build-externals/eng/common/init-tools-native.sh ./src/source-build-externals/eng/common/cibuild.sh ./src/source-build-externals/eng/common/build.sh ./src/source-build-externals/src/azure-activedirectory-identitymodel-extensions-for-dotnet/test.sh ./src/source-build-externals/src/azure-activedirectory-identitymodel-extensions-for-dotnet/build.sh ./src/source-build-externals/check-submodules.sh ./src/source-build-externals/build.sh ./src/cecil/eng/common/dotnet-install.sh ./src/cecil/eng/common/generate-sbom-prep.sh ./src/cecil/eng/common/tools.sh ./src/cecil/eng/common/cross/build-rootfs.sh ./src/cecil/eng/common/cross/build-android-rootfs.sh ./src/cecil/eng/common/darc-init.sh ./src/cecil/eng/common/msbuild.sh ./src/cecil/eng/common/native/install-cmake-test.sh ./src/cecil/eng/common/native/init-compiler.sh ./src/cecil/eng/common/native/common-library.sh ./src/cecil/eng/common/native/install-cmake.sh ./src/cecil/eng/common/internal-feed-operations.sh ./src/cecil/eng/common/pipeline-logging-functions.sh ./src/cecil/eng/common/SetupNugetSources.sh ./src/cecil/eng/common/init-tools-native.sh ./src/cecil/eng/common/cibuild.sh ./src/cecil/eng/common/build.sh ./src/cecil/build.sh ./src/installer/eng/vmr-sync.sh ./src/installer/eng/common/dotnet-install.sh ./src/installer/eng/common/tools.sh ./src/installer/eng/common/cross/build-rootfs.sh ./src/installer/eng/common/cross/build-android-rootfs.sh ./src/installer/eng/common/darc-init.sh ./src/installer/eng/common/msbuild.sh ./src/installer/eng/common/native/install-cmake-test.sh ./src/installer/eng/common/native/common-library.sh ./src/installer/eng/common/native/install-cmake.sh ./src/installer/eng/common/internal-feed-operations.sh ./src/installer/eng/common/pipeline-logging-functions.sh ./src/installer/eng/common/init-tools-native.sh ./src/installer/eng/common/cibuild.sh ./src/installer/eng/common/build.sh ./src/installer/.devcontainer/vmr-source-build/init.sh ./src/installer/.devcontainer/vmr-source-build/synchronize-vmr.sh ./src/installer/run-build.sh ./src/installer/build.sh ./src/test-templates/eng/common/dotnet-install.sh ./src/test-templates/eng/common/tools.sh ./src/test-templates/eng/common/cross/build-rootfs.sh ./src/test-templates/eng/common/cross/build-android-rootfs.sh ./src/test-templates/eng/common/darc-init.sh ./src/test-templates/eng/common/msbuild.sh ./src/test-templates/eng/common/native/install-cmake-test.sh ./src/test-templates/eng/common/native/common-library.sh ./src/test-templates/eng/common/native/install-cmake.sh ./src/test-templates/eng/common/internal-feed-operations.sh ./src/test-templates/eng/common/pipeline-logging-functions.sh ./src/test-templates/eng/common/SetupNugetSources.sh ./src/test-templates/eng/common/init-tools-native.sh ./src/test-templates/eng/common/cibuild.sh ./src/test-templates/eng/common/build.sh ./src/test-templates/build.sh ./src/fsharp/restore.sh ./src/fsharp/test.sh ./src/fsharp/eng/cibuild.sh ./src/fsharp/eng/build.sh ./src/fsharp/eng/common/dotnet-install.sh ./src/fsharp/eng/common/tools.sh ./src/fsharp/eng/common/cross/build-rootfs.sh ./src/fsharp/eng/common/cross/build-android-rootfs.sh ./src/fsharp/eng/common/darc-init.sh ./src/fsharp/eng/common/msbuild.sh ./src/fsharp/eng/common/native/install-cmake-test.sh ./src/fsharp/eng/common/native/common-library.sh ./src/fsharp/eng/common/native/install-cmake.sh ./src/fsharp/eng/common/internal-feed-operations.sh ./src/fsharp/eng/common/pipeline-logging-functions.sh ./src/fsharp/eng/common/init-tools-native.sh ./src/fsharp/eng/common/cibuild.sh ./src/fsharp/eng/common/build.sh ./src/fsharp/scripts/dotnet-install.sh ./src/fsharp/scripts/diff-fsharp-repos.sh ./src/fsharp/build.sh ./src/sourcelink/restore.sh ./src/sourcelink/test.sh ./src/sourcelink/eng/cibuild.sh ./src/sourcelink/eng/common/dotnet-install.sh ./src/sourcelink/eng/common/tools.sh ./src/sourcelink/eng/common/cross/build-rootfs.sh ./src/sourcelink/eng/common/cross/build-android-rootfs.sh ./src/sourcelink/eng/common/darc-init.sh ./src/sourcelink/eng/common/msbuild.sh ./src/sourcelink/eng/common/native/install-cmake-test.sh ./src/sourcelink/eng/common/native/common-library.sh ./src/sourcelink/eng/common/native/install-cmake.sh ./src/sourcelink/eng/common/internal-feed-operations.sh ./src/sourcelink/eng/common/pipeline-logging-functions.sh ./src/sourcelink/eng/common/init-tools-native.sh ./src/sourcelink/eng/common/cibuild.sh ./src/sourcelink/eng/common/build.sh ./src/sourcelink/build.sh ./.devcontainer/init.sh ./.devcontainer/synchronize-vmr.sh ./build.sh
./prep.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/install-nuget-credprovider.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/scripts/ci-source-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/razor/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/command-line-api/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/command-line-api/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/command-line-api/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/command-line-api/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/command-line-api/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/command-line-api/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/nuget-client/eng/source-build/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/dotnet.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/native/version/copy_version_files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/native/generateversionscript.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/native/genmoduleindex.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/native/generateexportedsymbols.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/native/build-commons.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/native/gen-buildsys.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/docker-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/src/SOS/lldbplugin.tests/testsos.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/src/Tools/dotnet-trace/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/src/Tools/dotnet-trace/run.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/diagnostics/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/cibuild_bootstrapped_msbuild.sh: interpreter directive changed from "#! /bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/msbuild/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/cross/armel/tizen-fetch.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/cross/armel/tizen-build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xdt/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/xliff-tasks/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/evaluate-changed-paths.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/prepare-tests.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/helix/content/installnode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/helix/content/installjdk.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/scripts/upload-cores.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/scripts/install-nginx.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/scripts/prepare-sourcebuild-globaljson.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/scripts/KillProcesses.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/SetupNugetSources.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/startvscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/dockerbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Analyzers/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/SiteExtensions/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Framework/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Caching/startvscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Caching/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Security/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Mvc/startvscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Mvc/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Logging.AzureAppServices/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Installers/Debian/tools/test/test_assets/test_package_layout/package_root/test_called.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Installers/Debian/tools/test/test_assets/test_package_layout/package_root/path_relative_to_package_root/test_exe.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Installers/Debian/tools/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Shared/TestCertificates/make-test-certs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Shared/runtime/CopyToAspNetCore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Shared/runtime/CopyToRuntime.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Shared/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Features/JsonPatch/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Antiforgery/startvscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Antiforgery/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Testing/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Http/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/FileProviders/Manifest.MSBuildTask/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/FileProviders/Embedded/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Components/benchmarkapps/Wasm.Performance/exec.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Components/startvscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Components/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/HealthChecks/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Grpc/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/DefaultBuilder/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Razor/startvscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Razor/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Middleware/WebSockets/setup-wstest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Middleware/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/JSInterop/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/ObjectPool/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Tools/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/ProjectTemplates/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/WebEncoders/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Localization/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/SignalR/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Hosting/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Identity/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Html.Abstractions/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/HttpClientFactory/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Servers/Kestrel/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Servers/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/OpenApi/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/DataProtection/startvscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/DataProtection/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Configuration.KeyPerFile/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Azure/startvscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/Azure/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/unity_requestlicense.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/unity_applylicense.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/copy_assets.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspnetcore/src/submodules/MessagePack-CSharp/src/MessagePack.UnityClient/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/SearchCache/InstallAzureCLI.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/templating/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/generate-sbom-prep.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/cross/tizen-fetch.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/cross/tizen-build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/SetupNugetSources.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/src/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/git-clone-to-dir.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/arcade/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn-analyzers/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn-analyzers/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn-analyzers/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn-analyzers/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn-analyzers/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/roslyn-analyzers/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/dogfood.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sdk/documentation/manpages/tool/run_docker.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/sdk/documentation/manpages/tool/update-man-pages.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/sdk/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/vstest/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/vstest/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/vstest/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/vstest/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/vstest/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/.devcontainer/scripts/container-creation.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/format/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/clang-wrapper.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/emsdk/eng/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/SetupNugetSources.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/bazel/emscripten_toolchain/emcc.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/bazel/emscripten_toolchain/emar.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/bazel/emscripten_toolchain/emcc_link.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/bazel/emscripten_toolchain/env.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/scripts/update_bazel_workspace.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/test/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/test/test_source_env.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/test/test_bazel_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/test/test_bazel.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/emsdk/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/deployment-tools/eng/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/deployment-tools/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/deployment-tools/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/deployment-tools/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/symreader/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/symreader/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/symreader/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/symreader/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/symreader/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/symreader/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/symreader/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/symreader/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/dotnet.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/generate-sbom-prep.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/cross/tizen-fetch.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/cross/tizen-build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/native/init-compiler.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/aspire/eng/common/native/init-os-and-arch.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/native/init-distro-rid.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/SetupNugetSources.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/aspire/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/src/targetPacks/build-il.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/generate.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-assets/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/dotnet.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/install-nuget-credprovider-then-msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/testing/BionicRunOnDevice.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/eng/testing/performance/create-provisioning-profile.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/testing/performance/performance-setup.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/docker/build-docker-sdk.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/formatting/download-tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/formatting/format.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/eng/pipelines/evaluate-changed-paths.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/pipelines/evaluate-changed-darc-deps.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/install-nuget-credprovider-then-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/native/version/copy_version_files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/native/generateversionscript.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/native/genmoduleindex.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/native/generateexportedsymbols.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/native/build-commons.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/native/gen-buildsys.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/install-native-dependencies.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/eng/install-nuget-credprovider.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/cross/tizen-fetch.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/cross/tizen-build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/tools/illink/test/Mono.Linker.Tests.Cases/Symbols/Dependencies/LibraryWithMdb/compile.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/tests/baseservices/TieredCompilation/RunBasicTestWithMcj.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/tests/runtesttilstable.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/tests/Common/scripts/run-gc-reliability-framework.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/tests/Common/scripts/nativeaottest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/tests/Common/scripts/runincontext.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/tests/Common/scripts/bringup_runtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/tests/runparallel.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/tests/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/tests/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/tools/Common/JitInterface/ThunkGenerator/gen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/build-runtime.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/enablesanitizers.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/nativeresources/processrc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/_build-commons.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/run-cppcheck.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/debug/ee/amd64/gen_amd64InstrDecode/createTables.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/generateredefinesfile.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/pal/tools/setup-ubuntuvm.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/pal/tools/gen-dactable-rva.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/coreclr/pal/tests/palsuite/runpaltests.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/libraries/System.Net.Security/tests/StressTests/SslStress/build-local.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/libraries/System.Net.Security/tests/StressTests/SslStress/run-docker-compose.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/libraries/System.Net.Http/tests/StressTests/HttpStress/build-local.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/libraries/System.Net.Http/tests/StressTests/HttpStress/run-docker-compose.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/libraries/System.Security.Cryptography/tests/osslplugins/test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/libraries/System.Security.Cryptography/tests/osslplugins/install-engine.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/libraries/System.Security.Cryptography/tests/osslplugins/build.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/libraries/Common/tests/System/Net/StressTests/build-local.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/libraries/Common/tests/System/Net/StressTests/run-docker-compose.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/native/external/brotli/fuzz/test_fuzzer.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/native/libs/build-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/native/libs/build-local.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/native/libs/verify-entrypoints.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/native/libs/verify-so.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/native/corehost/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/src/mono/mono/tests/array-coop-int.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_ctor_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_stelem_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_stack_0_pop_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_invalid_ret_type.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_localloc_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_ldobj_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_branch_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_call_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_ret_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_self_nested_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_stack_1_pop_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_ldtoken_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_ldlen_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_type_visibility_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_ldelema_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_store_indirect_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_tail_call_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_cpobj_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_generic_argument_constraints_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_il_overflow_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_ldftn_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_double_nesting_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_obj_store_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_newarr_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_bad_op_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_bin_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_ldvirtftn_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_tests.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_overlapped_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_newobj_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_stack_0_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_cast_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_sizeof_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_mkrefany.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_field_store_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_method_constraint_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_load_indirect_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_ldelem_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_nested_access_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_store_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_unbox_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_access_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_exception_branch_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_endfinally_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_exception_overlap_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_leave_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_bool_branch_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_switch_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_throw_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_initobj_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_unary_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_type_constraint_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_constrained_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_stobj_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_cmmp_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_endfilter_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_delegate_compat_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_field_valuetype_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_cross_nested_access_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_prefix_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_delegate_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_unbox_any_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_boxed_genarg_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_load_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_stack_merge_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/verifier/make_rethrow_test.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/array-coop-smallvt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/tests/array-coop-bigvt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/arch/arm/vfpops.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/arch/arm/dpiops.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/runtime/src/mono/mono/arch/riscv/riscv-codegen-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/.devcontainer/scripts/onCreateCommand.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/.devcontainer/scripts/postCreateCommand.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/runtime/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/extract-patches.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/git-clone-to-dir.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/src/azure-activedirectory-identitymodel-extensions-for-dotnet/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/src/azure-activedirectory-identitymodel-extensions-for-dotnet/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/check-submodules.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/source-build-externals/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/generate-sbom-prep.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/native/init-compiler.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/cecil/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/SetupNugetSources.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/cecil/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/vmr-sync.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/.devcontainer/vmr-source-build/init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/.devcontainer/vmr-source-build/synchronize-vmr.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/run-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/installer/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/SetupNugetSources.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/test-templates/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/scripts/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/fsharp/scripts/diff-fsharp-repos.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
./src/fsharp/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/dotnet-install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/tools.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/cross/build-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/cross/build-android-rootfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/darc-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/msbuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/native/install-cmake-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/native/common-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/native/install-cmake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/internal-feed-operations.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/pipeline-logging-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/init-tools-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/cibuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/eng/common/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./src/sourcelink/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./.devcontainer/init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./.devcontainer/synchronize-vmr.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
./build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
  ./.dotnet SDK directory exists...it will not be installed
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Detected '--': passing remaining parameters '-p:PortableBuild=true -p:TargetRid=linux-riscv64' as build.sh arguments.
Found bootstrap SDK 8.0.129, bootstrap Arcade 8.0.0-beta.26278.3, bootstrap SourceLink 8.0.0-beta.23615.1
[?1h=[?1h=[?1h=[?1h=[?1h=[?1h=[?1h=[?1h=[?1h=Shutting down MSBuild server...
Shutting down VB/C# compiler server...
[?1h=[39;49m[92mVB/C# compiler server shut down successfully.[39;49m
[39;49m[92mMSBuild server shut down successfully.[39;49m
[?1h=MSBuild version 17.8.49+7806cbf7b for .NET
[39;49m[93m/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/eng/tools/init-build.proj(6,3): warning MSB4011: "/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/git-info/AllRepoVersions.props" cannot be imported again. It was already imported at "/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/Directory.Build.props (204,3)". This is most likely a build authoring error. This subsequent import will be ignored. 
[39;49m  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/eng/tools/tasks/Microsoft.DotNet.SourceBuild.Tasks.XPlat/Microsoft.DotNet.SourceBuild.Tasks.XPlat.csproj (in 600 ms).
  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/eng/tools/tasks/SourceBuild.MSBuildSdkResolver/SourceBuild.MSBuildSdkResolver.csproj (in 150 ms).
  Microsoft.DotNet.SourceBuild.Tasks.XPlat -> /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/eng/tools/tasks/Microsoft.DotNet.SourceBuild.Tasks.XPlat/bin/Release/Microsoft.DotNet.SourceBuild.Tasks.XPlat.dll
  SourceBuild.MSBuildSdkResolver -> /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/x64/Release/SourceBuild.MSBuildSdkResolver.dll
  Adding resolver to SDK: SourceBuild.MSBuildSdkResolver -> /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/sdk/8.0.129/SdkResolvers/SourceBuild.MSBuildSdkResolver/SourceBuild.MSBuildSdkResolver.dll
  Decompressing '/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/Microsoft.DotNet.Arcade.Sdk.8.0.0-beta.26278.3.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.26278.3/'...
[?1h=[?1h=Shutting down MSBuild server...
Shutting down VB/C# compiler server...
[39;49m[92mMSBuild server shut down successfully.[39;49m
[?1h=[39;49m[92mVB/C# compiler server shut down successfully.[39;49m
[?1h=MSBuild version 17.8.49+7806cbf7b for .NET
[SourceBuiltSdkResolver] Looking for SDK Microsoft.NET.Sdk. Detected config(s) in env: 'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26278.3' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored//ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.26278.3'
[SourceBuiltSdkResolver] Looking for SDK Microsoft.DotNet.Arcade.Sdk. Detected config(s) in env: 'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26278.3' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored//ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.26278.3'
[SourceBuiltSdkResolver] Overriding Microsoft.DotNet.Arcade.Sdk with 'ARCADE'
[SourceBuiltSdkResolver] Looking for SDK Microsoft.NET.SDK.WorkloadAutoImportPropsLocator. Detected config(s) in env: 'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26278.3' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored//ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.26278.3'
[SourceBuiltSdkResolver] Looking for SDK Microsoft.NET.SDK.WorkloadManifestTargetsLocator. Detected config(s) in env: 'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26278.3' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored//ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.26278.3'
[39;49m[93m/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/eng/tools/init-build.proj(6,3): warning MSB4011: "/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/git-info/AllRepoVersions.props" cannot be imported again. It was already imported at "/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/Directory.Build.props (204,3)". This is most likely a build authoring error. This subsequent import will be ignored. 
[39;49m  Building dependencies [source-build-assets;arcade;command-line-api;sourcelink;diagnostics;emsdk;xliff-tasks;cecil;symreader;source-build-externals;runtime;roslyn;xdt;msbuild;roslyn-analyzers;aspnetcore;razor;deployment-tools;format;nuget-client;templating;test-templates;fsharp;vstest;sdk;aspire;installer;package-source-build] needed by 'dotnet'.
  source-build-assets using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.source-build-assets.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.source-build-assets.Previous.props
  DirSize Before Building source-build-assets
[?1h=  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  VB/C# compiler server shut down successfully.
  MSBuild server shut down successfully.
[?1h=  [14:00:58.96] Building 'source-build-assets'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/source-build-assets/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.source-build-assets.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime= /p:MicrosoftNetCoreIlasmPackageRuntimeId=linux-x64 /p:LocalNuGetPackageCacheDirectory=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/source-build-assets-cache
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/source-build-assets.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.source-build-assets.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=alpha.1
      PackageVersionStamp=alpha.1
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20260601.2
      BUILD_BUILDNUMBER=20260601.2
      GitCommitCount=
      GitCommitHash=2bb24ee4d15de5a4550abed0265ca9e0ef0beae3
      GitInfoCommitHash=2bb24ee4d15de5a4550abed0265ca9e0ef0beae3
      SourceRevisionId=2bb24ee4d15de5a4550abed0265ca9e0ef0beae3
      RepositoryCommit=2bb24ee4d15de5a4550abed0265ca9e0ef0beae3
      COMMIT_SHA=2bb24ee4d15de5a4550abed0265ca9e0ef0beae3
      GIT_COMMIT=2bb24ee4d15de5a4550abed0265ca9e0ef0beae3
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/source-build-assets/
      LatestCommit=2bb24ee4d15de5a4550abed0265ca9e0ef0beae3
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26278.3
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.26278.3/
[?1h=  [14:02:10.93] Building 'source-build-assets'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/source-build-assets/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.source-build-assets.8.0.0-alpha.1.26301.2.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.source-build-assets.8.0.0-alpha.1.26301.2/'...
  New NuGet package(s) after building source-build-assets:
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
  DirSize After Building source-build-assets
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   23G  262G   8% /
[?1h=  DirSize After CleanupRepo source-build-assets
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  arcade using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.arcade.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.arcade.Previous.props
  DirSize Before Building arcade
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  MSBuild server shut down successfully.
  VB/C# compiler server shut down successfully.
[?1h=  [14:02:15.35] Building 'arcade'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/arcade/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.arcade.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime= --warnAsError false
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/arcade.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.arcade.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=beta
      PackageVersionStamp=beta
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20260721.5
      BUILD_BUILDNUMBER=20260721.5
      GitCommitCount=
      GitCommitHash=444c2ef3c414558e2e409ee346f1faebb19687eb
      GitInfoCommitHash=444c2ef3c414558e2e409ee346f1faebb19687eb
      SourceRevisionId=444c2ef3c414558e2e409ee346f1faebb19687eb
      RepositoryCommit=444c2ef3c414558e2e409ee346f1faebb19687eb
      COMMIT_SHA=444c2ef3c414558e2e409ee346f1faebb19687eb
      GIT_COMMIT=444c2ef3c414558e2e409ee346f1faebb19687eb
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/arcade/
      UsingToolMicrosoftNetCompilers=false
      useInstalledDotNetCli=false
      LatestCommit=444c2ef3c414558e2e409ee346f1faebb19687eb
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26278.3
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.26278.3/
[?1h=  [14:02:25.10] Building 'arcade'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/arcade/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.arcade.8.0.0-beta.26371.5.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.arcade.8.0.0-beta.26371.5/'...
  New NuGet package(s) after building arcade:
    -> Microsoft.Arcade.Common 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Arcade.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.ArcadeLogging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Archives 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Installers 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Packaging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.TargetFramework 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Templating 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Workloads 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CMake.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CodeAnalysis 8.0.0-beta.26371.5
    -> Microsoft.DotNet.GenFacades 8.0.0-beta.26371.5
    -> Microsoft.DotNet.NuGetRepack.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.PackageTesting 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SharedFramework.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SignTool 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SourceBuild.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Tar 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.arcade 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
  DirSize After Building arcade
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  262G   8% /
[?1h=  DirSize After CleanupRepo arcade
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/Microsoft.DotNet.Arcade.Sdk.8.0.0-beta.26371.5.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/'...
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/Microsoft.DotNet.Build.Tasks.Packaging.8.0.0-beta.26371.5.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/'...
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/Microsoft.DotNet.Build.Tasks.TargetFramework.8.0.0-beta.26371.5.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/'...
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/Microsoft.DotNet.SharedFramework.Sdk.8.0.0-beta.26371.5.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/'...
[?1h=  Building dependencies [arcade] needed by 'command-line-api'.
  command-line-api using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.command-line-api.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.command-line-api.Previous.props
  DirSize Before Building command-line-api
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  VB/C# compiler server shut down successfully.
  MSBuild server shut down successfully.
[?1h=  [14:02:26.86] Building 'command-line-api'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/command-line-api/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.command-line-api.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime= --warnAsError false --nodereuse false
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/command-line-api.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.command-line-api.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _InitializeToolset=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=
      PackageVersionStamp=
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20230706.1
      BUILD_BUILDNUMBER=20230706.1
      GitCommitCount=
      GitCommitHash=02fe27cd6a9b001c8feb7938e6ef4b3799745759
      GitInfoCommitHash=02fe27cd6a9b001c8feb7938e6ef4b3799745759
      SourceRevisionId=02fe27cd6a9b001c8feb7938e6ef4b3799745759
      RepositoryCommit=02fe27cd6a9b001c8feb7938e6ef4b3799745759
      COMMIT_SHA=02fe27cd6a9b001c8feb7938e6ef4b3799745759
      GIT_COMMIT=02fe27cd6a9b001c8feb7938e6ef4b3799745759
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/command-line-api/
      LatestCommit=02fe27cd6a9b001c8feb7938e6ef4b3799745759
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/
[?1h=  [14:02:36.81] Building 'command-line-api'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/command-line-api/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.command-line-api.0.1.435601.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.command-line-api.0.1.435601/'...
  New NuGet package(s) after building command-line-api:
    -> Microsoft.Arcade.Common 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Arcade.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.ArcadeLogging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Archives 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Installers 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Packaging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.TargetFramework 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Templating 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Workloads 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CMake.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CodeAnalysis 8.0.0-beta.26371.5
    -> Microsoft.DotNet.GenFacades 8.0.0-beta.26371.5
    -> Microsoft.DotNet.NuGetRepack.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.PackageTesting 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SharedFramework.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SignTool 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SourceBuild.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Tar 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.arcade 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.command-line-api 0.1.435601
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
    -> System.CommandLine 2.0.0-beta4.23356.1
    -> System.CommandLine.DragonFruit 0.4.0-alpha.23356.1
    -> System.CommandLine.NamingConventionBinder 2.0.0-beta4.23356.1
    -> System.CommandLine.Rendering 0.4.0-alpha.23356.1
  DirSize After Building command-line-api
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  DirSize After CleanupRepo command-line-api
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Building dependencies [command-line-api] needed by 'sourcelink'.
  sourcelink using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.sourcelink.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.sourcelink.Previous.props
  DirSize Before Building sourcelink
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  VB/C# compiler server shut down successfully.
  MSBuild server shut down successfully.
[?1h=  [14:02:37.79] Building 'sourcelink'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/sourcelink/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.sourcelink.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime=
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/sourcelink.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.sourcelink.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _InitializeToolset=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=beta
      PackageVersionStamp=beta
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20260701.4
      BUILD_BUILDNUMBER=20260701.4
      GitCommitCount=
      GitCommitHash=9d890a38e46320ae31bca88ea8adaa7861420a24
      GitInfoCommitHash=9d890a38e46320ae31bca88ea8adaa7861420a24
      SourceRevisionId=9d890a38e46320ae31bca88ea8adaa7861420a24
      RepositoryCommit=9d890a38e46320ae31bca88ea8adaa7861420a24
      COMMIT_SHA=9d890a38e46320ae31bca88ea8adaa7861420a24
      GIT_COMMIT=9d890a38e46320ae31bca88ea8adaa7861420a24
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/sourcelink/
      LatestCommit=9d890a38e46320ae31bca88ea8adaa7861420a24
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/
[?1h=  [14:02:47.08] Building 'sourcelink'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/sourcelink/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.sourcelink.8.0.0-beta.26351.4.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.sourcelink.8.0.0-beta.26351.4/'...
  New NuGet package(s) after building sourcelink:
    -> dotnet-sourcelink 8.0.0-beta.26351.4
    -> Microsoft.Arcade.Common 8.0.0-beta.26371.5
    -> Microsoft.Build.StandardCI 8.0.0-beta.26351.4
    -> Microsoft.Build.Tasks.Git 8.0.0-beta.26351.4
    -> Microsoft.DotNet.Arcade.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.ArcadeLogging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Archives 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Installers 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Packaging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.TargetFramework 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Templating 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Workloads 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CMake.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CodeAnalysis 8.0.0-beta.26371.5
    -> Microsoft.DotNet.GenFacades 8.0.0-beta.26371.5
    -> Microsoft.DotNet.NuGetRepack.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.PackageTesting 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SharedFramework.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SignTool 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SourceBuild.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Tar 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.arcade 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.command-line-api 0.1.435601
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
    -> Microsoft.SourceBuild.Intermediate.sourcelink 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureDevOpsServer.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureRepos.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Bitbucket.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Common 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitea 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitee 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitHub 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitLab 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitWeb 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Tools 8.0.0-beta.26351.4
    -> System.CommandLine 2.0.0-beta4.23356.1
    -> System.CommandLine.DragonFruit 0.4.0-alpha.23356.1
    -> System.CommandLine.NamingConventionBinder 2.0.0-beta4.23356.1
    -> System.CommandLine.Rendering 0.4.0-alpha.23356.1
  DirSize After Building sourcelink
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  262G   8% /
[?1h=  DirSize After CleanupRepo sourcelink
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  diagnostics using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.diagnostics.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.diagnostics.Previous.props
  DirSize Before Building diagnostics
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  VB/C# compiler server shut down successfully.
  MSBuild server shut down successfully.
[?1h=  [14:02:48.22] Building 'diagnostics'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/diagnostics/eng/common/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.diagnostics.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime=
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/diagnostics.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.diagnostics.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _InitializeToolset=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=preview
      PackageVersionStamp=preview
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20230411.1
      BUILD_BUILDNUMBER=20230411.1
      GitCommitCount=
      GitCommitHash=5ce78f66d89ea529e459abddb129ab36cb5bd936
      GitInfoCommitHash=5ce78f66d89ea529e459abddb129ab36cb5bd936
      SourceRevisionId=5ce78f66d89ea529e459abddb129ab36cb5bd936
      RepositoryCommit=5ce78f66d89ea529e459abddb129ab36cb5bd936
      COMMIT_SHA=5ce78f66d89ea529e459abddb129ab36cb5bd936
      GIT_COMMIT=5ce78f66d89ea529e459abddb129ab36cb5bd936
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/diagnostics/
      LatestCommit=5ce78f66d89ea529e459abddb129ab36cb5bd936
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/
[?1h=  [14:02:53.75] Building 'diagnostics'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/diagnostics/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.diagnostics.7.0.0-preview.23211.1.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.diagnostics.7.0.0-preview.23211.1/'...
  New NuGet package(s) after building diagnostics:
    -> dotnet-sourcelink 8.0.0-beta.26351.4
    -> Microsoft.Arcade.Common 8.0.0-beta.26371.5
    -> Microsoft.Build.StandardCI 8.0.0-beta.26351.4
    -> Microsoft.Build.Tasks.Git 8.0.0-beta.26351.4
    -> Microsoft.Diagnostics.NETCore.Client 0.2.0-preview.23211.1
    -> Microsoft.DotNet.Arcade.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.ArcadeLogging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Archives 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Installers 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Packaging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.TargetFramework 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Templating 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Workloads 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CMake.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CodeAnalysis 8.0.0-beta.26371.5
    -> Microsoft.DotNet.GenFacades 8.0.0-beta.26371.5
    -> Microsoft.DotNet.NuGetRepack.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.PackageTesting 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SharedFramework.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SignTool 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SourceBuild.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Tar 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.arcade 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.command-line-api 0.1.435601
    -> Microsoft.SourceBuild.Intermediate.diagnostics 7.0.0-preview.23211.1
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
    -> Microsoft.SourceBuild.Intermediate.sourcelink 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureDevOpsServer.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureRepos.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Bitbucket.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Common 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitea 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitee 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitHub 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitLab 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitWeb 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Tools 8.0.0-beta.26351.4
    -> System.CommandLine 2.0.0-beta4.23356.1
    -> System.CommandLine.DragonFruit 0.4.0-alpha.23356.1
    -> System.CommandLine.NamingConventionBinder 2.0.0-beta4.23356.1
    -> System.CommandLine.Rendering 0.4.0-alpha.23356.1
  DirSize After Building diagnostics
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  262G   8% /
[?1h=  DirSize After CleanupRepo diagnostics
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  emsdk using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.emsdk.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.emsdk.Previous.props
  DirSize Before Building emsdk
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  VB/C# compiler server shut down successfully.
  MSBuild server shut down successfully.
[?1h=  [14:02:54.74] Building 'emsdk'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/emsdk/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.emsdk.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime= /p:PackageRid=linux-riscv64 /p:AssetManifestOS=linux /p:PlatformName=-riscv64 /p:ForceBuildManifestOnly=true
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/emsdk.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.emsdk.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _InitializeToolset=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=servicing
      PackageVersionStamp=servicing
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20260706.2
      BUILD_BUILDNUMBER=20260706.2
      GitCommitCount=
      GitCommitHash=86f69e111f0c65545820c13c1008f63c3a673ea1
      GitInfoCommitHash=86f69e111f0c65545820c13c1008f63c3a673ea1
      SourceRevisionId=86f69e111f0c65545820c13c1008f63c3a673ea1
      RepositoryCommit=86f69e111f0c65545820c13c1008f63c3a673ea1
      COMMIT_SHA=86f69e111f0c65545820c13c1008f63c3a673ea1
      GIT_COMMIT=86f69e111f0c65545820c13c1008f63c3a673ea1
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/emsdk/
      LatestCommit=86f69e111f0c65545820c13c1008f63c3a673ea1
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/
[?1h=  [14:02:59.59] Building 'emsdk'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/emsdk/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.emsdk.8.0.30-servicing.26356.2.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.emsdk.8.0.30-servicing.26356.2/'...
  New NuGet package(s) after building emsdk:
    -> dotnet-sourcelink 8.0.0-beta.26351.4
    -> Microsoft.Arcade.Common 8.0.0-beta.26371.5
    -> Microsoft.Build.StandardCI 8.0.0-beta.26351.4
    -> Microsoft.Build.Tasks.Git 8.0.0-beta.26351.4
    -> Microsoft.Diagnostics.NETCore.Client 0.2.0-preview.23211.1
    -> Microsoft.DotNet.Arcade.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.ArcadeLogging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Archives 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Installers 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Packaging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.TargetFramework 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Templating 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Workloads 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CMake.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CodeAnalysis 8.0.0-beta.26371.5
    -> Microsoft.DotNet.GenFacades 8.0.0-beta.26371.5
    -> Microsoft.DotNet.NuGetRepack.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.PackageTesting 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SharedFramework.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SignTool 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SourceBuild.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Tar 8.0.0-beta.26371.5
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100.Transport 8.0.30-servicing.26356.2
    -> Microsoft.NET.Workload.Emscripten.net6.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.net7.Manifest-8.0.100 8.0.30
    -> Microsoft.SourceBuild.Intermediate.arcade 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.command-line-api 0.1.435601
    -> Microsoft.SourceBuild.Intermediate.diagnostics 7.0.0-preview.23211.1
    -> Microsoft.SourceBuild.Intermediate.emsdk 8.0.30-servicing.26356.2
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
    -> Microsoft.SourceBuild.Intermediate.sourcelink 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureDevOpsServer.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureRepos.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Bitbucket.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Common 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitea 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitee 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitHub 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitLab 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitWeb 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Tools 8.0.0-beta.26351.4
    -> System.CommandLine 2.0.0-beta4.23356.1
    -> System.CommandLine.DragonFruit 0.4.0-alpha.23356.1
    -> System.CommandLine.NamingConventionBinder 2.0.0-beta4.23356.1
    -> System.CommandLine.Rendering 0.4.0-alpha.23356.1
  DirSize After Building emsdk
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  DirSize After CleanupRepo emsdk
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  xliff-tasks using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.xliff-tasks.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.xliff-tasks.Previous.props
  DirSize Before Building xliff-tasks
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  VB/C# compiler server shut down successfully.
  MSBuild server shut down successfully.
[?1h=  [14:03:00.35] Building 'xliff-tasks'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/xliff-tasks/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.xliff-tasks.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime=
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/xliff-tasks.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.xliff-tasks.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _InitializeToolset=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=beta
      PackageVersionStamp=beta
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20230925.1
      BUILD_BUILDNUMBER=20230925.1
      GitCommitCount=
      GitCommitHash=73f0850939d96131c28cf6ea6ee5aacb4da0083a
      GitInfoCommitHash=73f0850939d96131c28cf6ea6ee5aacb4da0083a
      SourceRevisionId=73f0850939d96131c28cf6ea6ee5aacb4da0083a
      RepositoryCommit=73f0850939d96131c28cf6ea6ee5aacb4da0083a
      COMMIT_SHA=73f0850939d96131c28cf6ea6ee5aacb4da0083a
      GIT_COMMIT=73f0850939d96131c28cf6ea6ee5aacb4da0083a
      RepositoryType=Git
      DeterministicSourcePaths=false
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/xliff-tasks/
      LatestCommit=73f0850939d96131c28cf6ea6ee5aacb4da0083a
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/
[?1h=  [14:03:06.82] Building 'xliff-tasks'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/xliff-tasks/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.xliff-tasks.0.2.0-beta.23475.1.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.xliff-tasks.0.2.0-beta.23475.1/'...
  New NuGet package(s) after building xliff-tasks:
    -> dotnet-sourcelink 8.0.0-beta.26351.4
    -> Microsoft.Arcade.Common 8.0.0-beta.26371.5
    -> Microsoft.Build.StandardCI 8.0.0-beta.26351.4
    -> Microsoft.Build.Tasks.Git 8.0.0-beta.26351.4
    -> Microsoft.Diagnostics.NETCore.Client 0.2.0-preview.23211.1
    -> Microsoft.DotNet.Arcade.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.ArcadeLogging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Archives 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Installers 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Packaging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.TargetFramework 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Templating 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Workloads 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CMake.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CodeAnalysis 8.0.0-beta.26371.5
    -> Microsoft.DotNet.GenFacades 8.0.0-beta.26371.5
    -> Microsoft.DotNet.NuGetRepack.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.PackageTesting 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SharedFramework.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SignTool 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SourceBuild.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Tar 8.0.0-beta.26371.5
    -> Microsoft.DotNet.XliffTasks 0.2.0-beta.23475.1
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100.Transport 8.0.30-servicing.26356.2
    -> Microsoft.NET.Workload.Emscripten.net6.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.net7.Manifest-8.0.100 8.0.30
    -> Microsoft.SourceBuild.Intermediate.arcade 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.command-line-api 0.1.435601
    -> Microsoft.SourceBuild.Intermediate.diagnostics 7.0.0-preview.23211.1
    -> Microsoft.SourceBuild.Intermediate.emsdk 8.0.30-servicing.26356.2
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
    -> Microsoft.SourceBuild.Intermediate.sourcelink 8.0.0-beta.26351.4
    -> Microsoft.SourceBuild.Intermediate.xliff-tasks 0.2.0-beta.23475.1
    -> Microsoft.SourceLink.AzureDevOpsServer.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureRepos.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Bitbucket.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Common 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitea 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitee 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitHub 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitLab 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitWeb 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Tools 8.0.0-beta.26351.4
    -> System.CommandLine 2.0.0-beta4.23356.1
    -> System.CommandLine.DragonFruit 0.4.0-alpha.23356.1
    -> System.CommandLine.NamingConventionBinder 2.0.0-beta4.23356.1
    -> System.CommandLine.Rendering 0.4.0-alpha.23356.1
  DirSize After Building xliff-tasks
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  DirSize After CleanupRepo xliff-tasks
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Building dependencies [arcade] needed by 'cecil'.
  cecil using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.cecil.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.cecil.Previous.props
  DirSize Before Building cecil
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  VB/C# compiler server shut down successfully.
  MSBuild server shut down successfully.
[?1h=  [14:03:07.71] Building 'cecil'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/cecil/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.cecil.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime=
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/cecil.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.cecil.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _InitializeToolset=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=alpha
      PackageVersionStamp=alpha
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20260531.3
      BUILD_BUILDNUMBER=20260531.3
      GitCommitCount=
      GitCommitHash=fca1a685c57d208f52fd7e7ba48e2059e3bf0c34
      GitInfoCommitHash=fca1a685c57d208f52fd7e7ba48e2059e3bf0c34
      SourceRevisionId=fca1a685c57d208f52fd7e7ba48e2059e3bf0c34
      RepositoryCommit=fca1a685c57d208f52fd7e7ba48e2059e3bf0c34
      COMMIT_SHA=fca1a685c57d208f52fd7e7ba48e2059e3bf0c34
      GIT_COMMIT=fca1a685c57d208f52fd7e7ba48e2059e3bf0c34
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/cecil/
      LatestCommit=fca1a685c57d208f52fd7e7ba48e2059e3bf0c34
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/
[?1h=  [14:03:14.96] Building 'cecil'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/cecil/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.cecil.0.11.4-alpha.26281.3.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.cecil.0.11.4-alpha.26281.3/'...
  New NuGet package(s) after building cecil:
    -> dotnet-sourcelink 8.0.0-beta.26351.4
    -> Microsoft.Arcade.Common 8.0.0-beta.26371.5
    -> Microsoft.Build.StandardCI 8.0.0-beta.26351.4
    -> Microsoft.Build.Tasks.Git 8.0.0-beta.26351.4
    -> Microsoft.Diagnostics.NETCore.Client 0.2.0-preview.23211.1
    -> Microsoft.DotNet.Arcade.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.ArcadeLogging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Archives 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Installers 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Packaging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.TargetFramework 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Templating 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Workloads 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Cecil 0.11.4-alpha.26281.3
    -> Microsoft.DotNet.CMake.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CodeAnalysis 8.0.0-beta.26371.5
    -> Microsoft.DotNet.GenFacades 8.0.0-beta.26371.5
    -> Microsoft.DotNet.NuGetRepack.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.PackageTesting 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SharedFramework.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SignTool 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SourceBuild.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Tar 8.0.0-beta.26371.5
    -> Microsoft.DotNet.XliffTasks 0.2.0-beta.23475.1
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100.Transport 8.0.30-servicing.26356.2
    -> Microsoft.NET.Workload.Emscripten.net6.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.net7.Manifest-8.0.100 8.0.30
    -> Microsoft.SourceBuild.Intermediate.arcade 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.cecil 0.11.4-alpha.26281.3
    -> Microsoft.SourceBuild.Intermediate.command-line-api 0.1.435601
    -> Microsoft.SourceBuild.Intermediate.diagnostics 7.0.0-preview.23211.1
    -> Microsoft.SourceBuild.Intermediate.emsdk 8.0.30-servicing.26356.2
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
    -> Microsoft.SourceBuild.Intermediate.sourcelink 8.0.0-beta.26351.4
    -> Microsoft.SourceBuild.Intermediate.xliff-tasks 0.2.0-beta.23475.1
    -> Microsoft.SourceLink.AzureDevOpsServer.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureRepos.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Bitbucket.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Common 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitea 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitee 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitHub 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitLab 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitWeb 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Tools 8.0.0-beta.26351.4
    -> System.CommandLine 2.0.0-beta4.23356.1
    -> System.CommandLine.DragonFruit 0.4.0-alpha.23356.1
    -> System.CommandLine.NamingConventionBinder 2.0.0-beta4.23356.1
    -> System.CommandLine.Rendering 0.4.0-alpha.23356.1
  DirSize After Building cecil
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  262G   8% /
[?1h=  DirSize After CleanupRepo cecil
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  symreader using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.symreader.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.symreader.Previous.props
  DirSize Before Building symreader
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  VB/C# compiler server shut down successfully.
  MSBuild server shut down successfully.
[?1h=  [14:03:15.78] Building 'symreader'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/symreader/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.symreader.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime=
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/symreader.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.symreader.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _InitializeToolset=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=beta
      PackageVersionStamp=beta
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20230503.1
      BUILD_BUILDNUMBER=20230503.1
      GitCommitCount=
      GitCommitHash=2c8079e2e8e78c0cd11ac75a32014756136ecdb9
      GitInfoCommitHash=2c8079e2e8e78c0cd11ac75a32014756136ecdb9
      SourceRevisionId=2c8079e2e8e78c0cd11ac75a32014756136ecdb9
      RepositoryCommit=2c8079e2e8e78c0cd11ac75a32014756136ecdb9
      COMMIT_SHA=2c8079e2e8e78c0cd11ac75a32014756136ecdb9
      GIT_COMMIT=2c8079e2e8e78c0cd11ac75a32014756136ecdb9
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/symreader/
      LatestCommit=2c8079e2e8e78c0cd11ac75a32014756136ecdb9
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/
[?1h=  [14:03:21.26] Building 'symreader'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/symreader/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.symreader.2.1.0-beta.23253.1.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.symreader.2.1.0-beta.23253.1/'...
  New NuGet package(s) after building symreader:
    -> dotnet-sourcelink 8.0.0-beta.26351.4
    -> Microsoft.Arcade.Common 8.0.0-beta.26371.5
    -> Microsoft.Build.StandardCI 8.0.0-beta.26351.4
    -> Microsoft.Build.Tasks.Git 8.0.0-beta.26351.4
    -> Microsoft.Diagnostics.NETCore.Client 0.2.0-preview.23211.1
    -> Microsoft.DiaSymReader 2.1.0-beta.23253.1
    -> Microsoft.DiaSymReader 2.1.0-beta.final
    -> Microsoft.DiaSymReader 2.1.0
    -> Microsoft.DotNet.Arcade.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.ArcadeLogging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Archives 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Installers 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Packaging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.TargetFramework 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Templating 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Workloads 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Cecil 0.11.4-alpha.26281.3
    -> Microsoft.DotNet.CMake.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CodeAnalysis 8.0.0-beta.26371.5
    -> Microsoft.DotNet.GenFacades 8.0.0-beta.26371.5
    -> Microsoft.DotNet.NuGetRepack.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.PackageTesting 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SharedFramework.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SignTool 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SourceBuild.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Tar 8.0.0-beta.26371.5
    -> Microsoft.DotNet.XliffTasks 0.2.0-beta.23475.1
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100.Transport 8.0.30-servicing.26356.2
    -> Microsoft.NET.Workload.Emscripten.net6.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.net7.Manifest-8.0.100 8.0.30
    -> Microsoft.SourceBuild.Intermediate.arcade 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.cecil 0.11.4-alpha.26281.3
    -> Microsoft.SourceBuild.Intermediate.command-line-api 0.1.435601
    -> Microsoft.SourceBuild.Intermediate.diagnostics 7.0.0-preview.23211.1
    -> Microsoft.SourceBuild.Intermediate.emsdk 8.0.30-servicing.26356.2
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
    -> Microsoft.SourceBuild.Intermediate.sourcelink 8.0.0-beta.26351.4
    -> Microsoft.SourceBuild.Intermediate.symreader 2.1.0-beta.23253.1
    -> Microsoft.SourceBuild.Intermediate.xliff-tasks 0.2.0-beta.23475.1
    -> Microsoft.SourceLink.AzureDevOpsServer.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureRepos.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Bitbucket.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Common 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitea 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitee 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitHub 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitLab 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitWeb 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Tools 8.0.0-beta.26351.4
    -> System.CommandLine 2.0.0-beta4.23356.1
    -> System.CommandLine.DragonFruit 0.4.0-alpha.23356.1
    -> System.CommandLine.NamingConventionBinder 2.0.0-beta4.23356.1
    -> System.CommandLine.Rendering 0.4.0-alpha.23356.1
  DirSize After Building symreader
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  262G   8% /
[?1h=  DirSize After CleanupRepo symreader
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  source-build-externals using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.source-build-externals.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.source-build-externals.Previous.props
  DirSize Before Building source-build-externals
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  263G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  VB/C# compiler server shut down successfully.
  MSBuild server shut down successfully.
[?1h=  [14:03:22.07] Building 'source-build-externals'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/source-build-externals/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.source-build-externals.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime=
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/source-build-externals.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.source-build-externals.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _InitializeToolset=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=alpha.1
      PackageVersionStamp=alpha.1
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20260714.1
      BUILD_BUILDNUMBER=20260714.1
      GitCommitCount=
      GitCommitHash=f6ae6a604f59a1f59d0fbf7fec68367404ed53d1
      GitInfoCommitHash=f6ae6a604f59a1f59d0fbf7fec68367404ed53d1
      SourceRevisionId=f6ae6a604f59a1f59d0fbf7fec68367404ed53d1
      RepositoryCommit=f6ae6a604f59a1f59d0fbf7fec68367404ed53d1
      COMMIT_SHA=f6ae6a604f59a1f59d0fbf7fec68367404ed53d1
      GIT_COMMIT=f6ae6a604f59a1f59d0fbf7fec68367404ed53d1
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/source-build-externals/
      LatestCommit=f6ae6a604f59a1f59d0fbf7fec68367404ed53d1
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/
[?1h=  [14:03:50.88] Building 'source-build-externals'...done
  Decompressing '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/source-build-externals/artifacts/packages/Release/NonShipping/Microsoft.SourceBuild.Intermediate.source-build-externals.8.0.0-alpha.1.26364.1.nupkg' into '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/extractArtifacts/Microsoft.SourceBuild.Intermediate.source-build-externals.8.0.0-alpha.1.26364.1/'...
  New NuGet package(s) after building source-build-externals:
    -> dotnet-sourcelink 8.0.0-beta.26351.4
    -> FSharp.NET.Sdk 1.0.4-bundled-0100
    -> Humanizer.Core 2.14.1
    -> Microsoft.ApplicationInsights 2.21.0
    -> Microsoft.Arcade.Common 8.0.0-beta.26371.5
    -> Microsoft.Build.Locator 1.6.10
    -> Microsoft.Build.StandardCI 8.0.0-beta.26351.4
    -> Microsoft.Build.Tasks.Git 8.0.0-beta.26351.4
    -> Microsoft.Css.Parser 1.0.0-20230414.1
    -> Microsoft.Diagnostics.NETCore.Client 0.2.0-preview.23211.1
    -> Microsoft.DiaSymReader 2.1.0-beta.23253.1
    -> Microsoft.DiaSymReader 2.1.0-beta.final
    -> Microsoft.DiaSymReader 2.1.0
    -> Microsoft.DotNet.Arcade.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.ArcadeLogging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Archives 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Installers 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Packaging 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.TargetFramework 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Templating 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Build.Tasks.Workloads 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Cecil 0.11.4-alpha.26281.3
    -> Microsoft.DotNet.CMake.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.CodeAnalysis 8.0.0-beta.26371.5
    -> Microsoft.DotNet.GenFacades 8.0.0-beta.26371.5
    -> Microsoft.DotNet.NuGetRepack.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.PackageTesting 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SharedFramework.Sdk 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SignTool 8.0.0-beta.26371.5
    -> Microsoft.DotNet.SourceBuild.Tasks 8.0.0-beta.26371.5
    -> Microsoft.DotNet.Tar 8.0.0-beta.26371.5
    -> Microsoft.DotNet.XliffTasks 0.2.0-beta.23475.1
    -> Microsoft.IdentityModel.Abstractions 7.7.3
    -> Microsoft.IdentityModel.JsonWebTokens 7.7.3
    -> Microsoft.IdentityModel.Logging 7.7.3
    -> Microsoft.IdentityModel.Tokens 7.7.3
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.Current.Manifest-8.0.100.Transport 8.0.30-servicing.26356.2
    -> Microsoft.NET.Workload.Emscripten.net6.Manifest-8.0.100 8.0.30
    -> Microsoft.NET.Workload.Emscripten.net7.Manifest-8.0.100 8.0.30
    -> Microsoft.SourceBuild.Intermediate.arcade 8.0.0-beta.26371.5
    -> Microsoft.SourceBuild.Intermediate.cecil 0.11.4-alpha.26281.3
    -> Microsoft.SourceBuild.Intermediate.command-line-api 0.1.435601
    -> Microsoft.SourceBuild.Intermediate.diagnostics 7.0.0-preview.23211.1
    -> Microsoft.SourceBuild.Intermediate.emsdk 8.0.30-servicing.26356.2
    -> Microsoft.SourceBuild.Intermediate.source-build-assets 8.0.0-alpha.1.26301.2
    -> Microsoft.SourceBuild.Intermediate.source-build-externals 8.0.0-alpha.1.26364.1
    -> Microsoft.SourceBuild.Intermediate.sourcelink 8.0.0-beta.26351.4
    -> Microsoft.SourceBuild.Intermediate.symreader 2.1.0-beta.23253.1
    -> Microsoft.SourceBuild.Intermediate.xliff-tasks 0.2.0-beta.23475.1
    -> Microsoft.SourceLink.AzureDevOpsServer.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.AzureRepos.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Bitbucket.Git 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Common 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitea 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Gitee 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitHub 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitLab 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.GitWeb 8.0.0-beta.26351.4
    -> Microsoft.SourceLink.Tools 8.0.0-beta.26351.4
    -> Newtonsoft.Json 13.0.3
    -> System.CommandLine 2.0.0-beta4.23356.1
    -> System.CommandLine.DragonFruit 0.4.0-alpha.23356.1
    -> System.CommandLine.NamingConventionBinder 2.0.0-beta4.23356.1
    -> System.CommandLine.Rendering 0.4.0-alpha.23356.1
    -> System.IdentityModel.Tokens.Jwt 7.7.3
    -> Valleysoft.DockerCredsProvider 2.2.4
    -> xunit.abstractions 2.0.3
    -> xunit.core 2.4.2
    -> xunit.extensibility.core 2.4.2
    -> xunit.extensibility.execution 2.4.2
    -> xunit.runner.utility 2.4.2
  DirSize After Building source-build-externals
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  262G   8% /
[?1h=  DirSize After CleanupRepo source-build-externals
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  262G   8% /
[?1h=  Building dependencies [arcade;cecil;symreader;source-build-externals] needed by 'runtime'.
  runtime using package version properties saved at /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.runtime.Current.props and /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.runtime.Previous.props
  DirSize Before Building runtime
  Filesystem      Size  Used Avail Use% Mounted on
  overlay         284G   22G  262G   8% /
[?1h=  Shutting down MSBuild server...
  Shutting down VB/C# compiler server...
  MSBuild server shut down successfully.
  VB/C# compiler server shut down successfully.
[?1h=  [14:03:53.08] Building 'runtime'
  Running command:
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.runtime.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime= /p:TargetRid=linux-riscv64 /p:RuntimeOS=linux /p:BaseOS=linux /p:SourceBuildNonPortable=true /p:UsingToolMicrosoftNetCompilers=false
    Log: /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/runtime.log
    With Environment Variables:
      DotNetBuildFromSource=true
      DotNetBuildFromSourceFlavor=Product
      DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.runtime.props
      DotNetRestorePackagesPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/restored/
      DotNetBuildOffline=true
      AddDotnetfeedProjectSource=false
      DOTNET_INSTALL_DIR=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      DOTNET_HOST_PATH=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/dotnet
      _InitializeDotNetCli=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _DotNetInstallDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/
      _InitializeToolset=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj
      _OverrideArcadeInitializeBuildToolFramework=net8.0
      DotNetUseShippingVersions=true
      PreReleaseVersionLabel=servicing
      PackageVersionStamp=servicing
      ContinuousIntegrationBuild=true
      MSBUILDDISABLENODEREUSE=1
      OfficialBuildId=20260717.20
      BUILD_BUILDNUMBER=20260717.20
      GitCommitCount=
      GitCommitHash=a83db3e0eb2defb6220e15dae2f1a0462fdbf99f
      GitInfoCommitHash=a83db3e0eb2defb6220e15dae2f1a0462fdbf99f
      SourceRevisionId=a83db3e0eb2defb6220e15dae2f1a0462fdbf99f
      RepositoryCommit=a83db3e0eb2defb6220e15dae2f1a0462fdbf99f
      COMMIT_SHA=a83db3e0eb2defb6220e15dae2f1a0462fdbf99f
      GIT_COMMIT=a83db3e0eb2defb6220e15dae2f1a0462fdbf99f
      RepositoryType=Git
      DeterministicSourcePaths=true
      SourceRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/
      BuildInParallel=false
      LatestCommit=a83db3e0eb2defb6220e15dae2f1a0462fdbf99f
      SOURCE_BUILT_SDK_ID_ARCADE=Microsoft.DotNet.Arcade.Sdk
      SOURCE_BUILT_SDK_ID_ARCADE_PACKAGING=Microsoft.DotNet.Build.Tasks.Packaging
      SOURCE_BUILT_SDK_ID_ARCADE_TGT_FX=Microsoft.DotNet.Build.Tasks.TargetFramework
      SOURCE_BUILT_SDK_ID_ARCADE_SHARED_FX_SDK=Microsoft.DotNet.SharedFramework.Sdk
      SOURCE_BUILT_SDK_VERSION_ARCADE=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_VERSION_ARCADE_PACKAGING=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_VERSION_ARCADE_TGT_FX=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_VERSION_ARCADE_SHARED_FX_SDK=8.0.0-beta.26371.5
      SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/
      SOURCE_BUILT_SDK_DIR_ARCADE_PACKAGING=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/
      SOURCE_BUILT_SDK_DIR_ARCADE_TGT_FX=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/
      SOURCE_BUILT_SDK_DIR_ARCADE_SHARED_FX_SDK=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/
[?1h=[39;49m[91m/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/repo-projects/Directory.Build.targets(265,5): error MSB3073: The command "/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/build.sh  --ci --configuration Release --restore --build --pack --publish -bl /p:ArcadeBuildFromSource=true /p:CopyWipIntoInnerSourceBuildRepo=true /p:DotNetBuildOffline=true /p:CopySrcInsteadOfClone=true /p:DotNetPackageVersionPropsPath="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.runtime.props" /p:AdditionalSourceBuiltNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/blob-feed/packages/" /p:ReferencePackageNupkgCacheDir="/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/prereqs/packages/reference/" /p:PreviouslySourceBuiltNupkgCacheDir="/nix/store/qli9jl5h42d4nx2q43646hbma1jjpa4c-Private.SourceBuilt.Artifacts.8.0.129-servicing.26326.1.centos.9-x64/" /p:SourceBuildUseMonoRuntime= /p:TargetRid=linux-riscv64 /p:RuntimeOS=linux /p:BaseOS=linux /p:SourceBuildNonPortable=true /p:UsingToolMicrosoftNetCompilers=false >> /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/runtime.log 2>&1" exited with code 1. [/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/repo-projects/runtime.proj]
[39;49m  ##vso[task.setvariable variable=Artifacts;isSecret=false;isOutput=true]/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts
  ##vso[task.setvariable variable=Artifacts.Toolset;isSecret=false;isOutput=true]/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/toolset
  ##vso[task.setvariable variable=Artifacts.Log;isSecret=false;isOutput=true]/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/log/Release
  ##vso[task.setvariable variable=Temp;isSecret=false;isOutput=true]/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/tmp/Release
  ##vso[task.setvariable variable=TMP;isSecret=false;isOutput=true]/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/tmp/Release
  ##vso[task.setvariable variable=NUGET_PLUGIN_HANDSHAKE_TIMEOUT_IN_SECONDS;isSecret=false;isOutput=true]20
  ##vso[task.setvariable variable=NUGET_PLUGIN_REQUEST_TIMEOUT_IN_SECONDS;isSecret=false;isOutput=true]20
      Determining projects to restore...
      Restored /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Tools.proj (in 207 ms).
    [SourceBuiltSdkResolver] Looking for SDK Microsoft.Build.Traversal. Detected config(s) in env:
    'ARCADE_PACKAGING' for 'Microsoft.DotNet.Build.Tasks.Packaging/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/'
    'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/'
    'ARCADE_SHARED_FX_SDK' for 'Microsoft.DotNet.SharedFramework.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/'
    'ARCADE_TGT_FX' for 'Microsoft.DotNet.Build.Tasks.TargetFramework/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/'
    [SourceBuiltSdkResolver] Looking for SDK Microsoft.NET.Sdk. Detected config(s) in env:
    'ARCADE_PACKAGING' for 'Microsoft.DotNet.Build.Tasks.Packaging/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/'
    'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/'
    'ARCADE_SHARED_FX_SDK' for 'Microsoft.DotNet.SharedFramework.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/'
    'ARCADE_TGT_FX' for 'Microsoft.DotNet.Build.Tasks.TargetFramework/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/'
    [SourceBuiltSdkResolver] Looking for SDK Microsoft.DotNet.Arcade.Sdk. Detected config(s) in env:
    'ARCADE_PACKAGING' for 'Microsoft.DotNet.Build.Tasks.Packaging/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/'
    'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/'
    'ARCADE_SHARED_FX_SDK' for 'Microsoft.DotNet.SharedFramework.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/'
    'ARCADE_TGT_FX' for 'Microsoft.DotNet.Build.Tasks.TargetFramework/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/'
    [SourceBuiltSdkResolver] Overriding Microsoft.DotNet.Arcade.Sdk with 'ARCADE'
      Determining projects to restore...
      [SourceBuiltSdkResolver] Looking for SDK Microsoft.Build.Traversal. Detected config(s) in env:
      'ARCADE_SHARED_FX_SDK' for 'Microsoft.DotNet.SharedFramework.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/'
      'ARCADE_TGT_FX' for 'Microsoft.DotNet.Build.Tasks.TargetFramework/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/'
      'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/'
      'ARCADE_PACKAGING' for 'Microsoft.DotNet.Build.Tasks.Packaging/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/'
      [SourceBuiltSdkResolver] Looking for SDK Microsoft.NET.Sdk. Detected config(s) in env:
      'ARCADE_SHARED_FX_SDK' for 'Microsoft.DotNet.SharedFramework.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/'
      'ARCADE_TGT_FX' for 'Microsoft.DotNet.Build.Tasks.TargetFramework/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/'
      'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/'
      'ARCADE_PACKAGING' for 'Microsoft.DotNet.Build.Tasks.Packaging/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/'
      [SourceBuiltSdkResolver] Looking for SDK Microsoft.DotNet.Arcade.Sdk. Detected config(s) in env:
      'ARCADE_SHARED_FX_SDK' for 'Microsoft.DotNet.SharedFramework.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/'
      'ARCADE_TGT_FX' for 'Microsoft.DotNet.Build.Tasks.TargetFramework/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/'
      'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/'
      'ARCADE_PACKAGING' for 'Microsoft.DotNet.Build.Tasks.Packaging/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/'
      [SourceBuiltSdkResolver] Overriding Microsoft.DotNet.Arcade.Sdk with 'ARCADE'
      [SourceBuiltSdkResolver] Looking for SDK Microsoft.Build.NoTargets. Detected config(s) in env:
      'ARCADE_SHARED_FX_SDK' for 'Microsoft.DotNet.SharedFramework.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/'
      'ARCADE_TGT_FX' for 'Microsoft.DotNet.Build.Tasks.TargetFramework/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/'
      'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/'
      'ARCADE_PACKAGING' for 'Microsoft.DotNet.Build.Tasks.Packaging/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/'
      [SourceBuiltSdkResolver] Looking for SDK Microsoft.DotNet.SharedFramework.Sdk. Detected config(s) in env:
      'ARCADE_SHARED_FX_SDK' for 'Microsoft.DotNet.SharedFramework.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.SharedFramework.Sdk/'
      'ARCADE_TGT_FX' for 'Microsoft.DotNet.Build.Tasks.TargetFramework/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.TargetFramework/'
      'ARCADE' for 'Microsoft.DotNet.Arcade.Sdk/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/'
      'ARCADE_PACKAGING' for 'Microsoft.DotNet.Build.Tasks.Packaging/8.0.0-beta.26371.5' at '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Build.Tasks.Packaging/'
      [SourceBuiltSdkResolver] Overriding Microsoft.DotNet.SharedFramework.Sdk with 'ARCADE_SHARED_FX_SDK'
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/sdk/8.0.129/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(90,5): error NETSDK1094: Unable to optimize assemblies for performance: a valid runtime package was not found. Either set the PublishReadyToRun property to false, or use a supported runtime identifier when publishing. When targeting .NET 6 or higher, make sure to restore packages with the PublishReadyToRun property set to true. [/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/Build.proj]
      Nothing to do. None of the projects specified contain packages to restore.
    
    Build FAILED.
    
    /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/.dotnet/sdk/8.0.129/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(90,5): error NETSDK1094: Unable to optimize assemblies for performance: a valid runtime package was not found. Either set the PublishReadyToRun property to false, or use a supported runtime identifier when publishing. When targeting .NET 6 or higher, make sure to restore packages with the PublishReadyToRun property set to true. [/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/Build.proj]
        0 Warning(s)
        1 Error(s)
    
    Time Elapsed 00:00:13.07
    Build failed with exit code 1. Check errors above.
  /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets(207,5): error MSB3073: The command "./build.sh  --arch riscv64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid linux-riscv64 /p:PackageOS=linux /p:ToolsOS=linux /p:AdditionalRuntimeIdentifierParent=linux /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20260717.20 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1. [/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj]
  ##vso[task.logissue type=error;sourcepath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets;linenumber=207;columnnumber=5;code=MSB3073;]The command "./build.sh  --arch riscv64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid linux-riscv64 /p:PackageOS=linux /p:ToolsOS=linux /p:AdditionalRuntimeIdentifierParent=linux /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20260717.20 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1.
  
  Build FAILED.
  
  /nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets(207,5): error MSB3073: The command "./build.sh  --arch riscv64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid linux-riscv64 /p:PackageOS=linux /p:ToolsOS=linux /p:AdditionalRuntimeIdentifierParent=linux /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20260717.20 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/obj/x64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1. [/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj]
      0 Warning(s)
      1 Error(s)
  
  Time Elapsed 00:00:27.74
  Build failed with exit code 1. Check errors above.
  
  'runtime' failed during build.
  See '/nix/var/nix/builds/nix-3257-3826540685/dotnet-8.0.130/artifacts/logs/runtime.log' for more information.
  'dotnet' failed during build.

```
