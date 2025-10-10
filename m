From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2509.1 -> 2510
Date: Fri, 10 Oct 2025 22:23:30 +0000
Message-ID: <450537.c3392479408@nixpkgs.nixlore.dev>
In-Reply-To: <450537@nixpkgs.nixlore.dev>
References: <450537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450537#issuecomment-3392479408
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450537`
Commit: [`ee148a339aecbc6ea92e9ee26d1f3f587b4fba52`](https://github.com/NixOS/nixpkgs/commit/ee148a339aecbc6ea92e9ee26d1f3f587b4fba52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee148a339aecbc6ea92e9ee26d1f3f587b4fba52..pull/450537/head))
Merge: [`570e792e3b9a08e59e2923044d89223fc809f682`](https://github.com/NixOS/nixpkgs/commit/570e792e3b9a08e59e2923044d89223fc809f682)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18419421160

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- fex
- fex-headless
- muvm

---

Error logs: `aarch64-linux`

fex
<pre>      |   ^                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/vmbx0slymb9c844iv10xb8k8dhb22vvq-clang-21.1.1-dev/include/clang/Frontend/TextDiagnosticPrinter.h:27:7: note: candidate constructor (the implicit copy constructor) not viable: requires 1 argument, but 2 were provided
   27 | class TextDiagnosticPrinter : public DiagnosticConsumer {
      |       ^~~~~~~~~~~~~~~~~~~~~
/build/source/unittests/ThunkLibs/generator.cpp:193:34: error: no matching member function for call to &#x27;createDiagnostics&#x27;
  193 |         clang::CompilerInstance::createDiagnostics(files-&gt;getVirtualFileSystem(), &amp;invocation-&gt;getDiagnosticOpts(), diag_consumer, false);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
/nix/store/vmbx0slymb9c844iv10xb8k8dhb22vvq-clang-21.1.1-dev/include/clang/Frontend/CompilerInstance.h:677:3: note: candidate function not viable: no known conversion from &#x27;DiagnosticOptions *&#x27; to &#x27;DiagnosticOptions &amp;&#x27; for 2nd argument; remove &amp;
  677 |   createDiagnostics(llvm::vfs::FileSystem &amp;VFS, DiagnosticOptions &amp;Opts,
      |   ^                                             ~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/vmbx0slymb9c844iv10xb8k8dhb22vvq-clang-21.1.1-dev/include/clang/Frontend/CompilerInstance.h:654:8: note: candidate function not viable: requires at most 3 arguments, but 4 were provided
  654 |   void createDiagnostics(llvm::vfs::FileSystem &amp;VFS,
      |        ^                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~
  655 |                          DiagnosticConsumer *Client = nullptr,
      |                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  656 |                          bool ShouldOwnClient = true);
      |                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~
2 errors generated.
[2624/7022] Building CXX object ThunkLibs/HostLibs/CMakeFiles/vulkan-host-32.dir/__/libvulkan/Host.cpp.o
ninja: build stopped: subcommand failed.</pre>

fex-headless
<pre>/nix/store/vmbx0slymb9c844iv10xb8k8dhb22vvq-clang-21.1.1-dev/include/clang/Frontend/TextDiagnosticPrinter.h:27:7: note: candidate constructor (the implicit copy constructor) not viable: requires 1 argument, but 2 were provided
   27 | class TextDiagnosticPrinter : public DiagnosticConsumer {
      |       ^~~~~~~~~~~~~~~~~~~~~
/build/source/unittests/ThunkLibs/generator.cpp:193:34: error: no matching member function for call to &#x27;createDiagnostics&#x27;
  193 |         clang::CompilerInstance::createDiagnostics(files-&gt;getVirtualFileSystem(), &amp;invocation-&gt;getDiagnosticOpts(), diag_consumer, false);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
/nix/store/vmbx0slymb9c844iv10xb8k8dhb22vvq-clang-21.1.1-dev/include/clang/Frontend/CompilerInstance.h:677:3: note: candidate function not viable: no known conversion from &#x27;DiagnosticOptions *&#x27; to &#x27;DiagnosticOptions &amp;&#x27; for 2nd argument; remove &amp;
  677 |   createDiagnostics(llvm::vfs::FileSystem &amp;VFS, DiagnosticOptions &amp;Opts,
      |   ^                                             ~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/vmbx0slymb9c844iv10xb8k8dhb22vvq-clang-21.1.1-dev/include/clang/Frontend/CompilerInstance.h:654:8: note: candidate function not viable: requires at most 3 arguments, but 4 were provided
  654 |   void createDiagnostics(llvm::vfs::FileSystem &amp;VFS,
      |        ^                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~
  655 |                          DiagnosticConsumer *Client = nullptr,
      |                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  656 |                          bool ShouldOwnClient = true);
      |                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~
2 errors generated.
[2620/7016] Building CXX object ThunkLibs/HostLibs/CMakeFiles/GL-host-32.dir/__/libGL/libGL_Host.cpp.o
[2621/7016] Building CXX object ThunkLibs/HostLibs/CMakeFiles/vulkan-host-32.dir/__/libvulkan/Host.cpp.o
ninja: build stopped: subcommand failed.</pre>
