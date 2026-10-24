From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mozc-ut and fcitx-mozc-ut: build failure
Date: Sat, 24 Oct 2026 11:19:04 +0000
Message-ID: <578288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578288
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

For current nixpkgs unstable (02c087f3fe673c9e317f206a627cb6b910336dbe), mozc-ut fails to build. Mozc also fails to build with a similar reason.

### Steps to reproduce

Enable fcitx5 with mozc-ut and build a system image.

 i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-mozc-ut
      fcitx5-gtk
    ];
  };

### Minimal reproducer
```nix

```
### Expected behaviour

Build runs successfully

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/5kp4ba6rz6l0bh3s1x9sab704b3q6jb4-mozc-2.30.5544.102.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9q4svdq941mqv0a1jn5ribj4n40wvfay-mozc-2.30.5544.102
       Last 25 log lines:
       >   /build/source/src/WORKSPACE.bazel:277:13: in <toplevel>
       > Repository rule http_archive defined at:
       >   /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:387:31: in <toplevel>
       > DEBUG: Rule 'zip_code_ken_all' indicated that a canonical reproducible form can be obtained by modifying arguments integrity = "sha256-ukxfIHQeqjRlHL3qHigygGzRI0TF6hX1wOjiWDFJyDY="
       > DEBUG: Repository zip_code_ken_all instantiated at:
       >   /build/source/src/WORKSPACE.bazel:270:13: in <toplevel>
       > Repository rule http_archive defined at:
       >   /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:387:31: in <toplevel>
       > Analyzing: 6 targets (183 packages loaded, 5874 targets configured)
       > [7 / 7] no actions running
       > INFO: Analyzed 6 targets (183 packages loaded, 5974 targets configured).
       > [189 / 1,207] Compiling absl/time/internal/cctz/src/time_zone_impl.cc; 0s linux-sandbox ... (12 actions, 10 running)
       > [266 / 1,207] Compiling absl/time/internal/cctz/src/time_zone_impl.cc; 1s linux-sandbox ... (12 actions, 11 running)
       > [322 / 1,320] Compiling absl/time/internal/cctz/src/time_zone_impl.cc; 2s linux-sandbox ... (12 actions, 11 running)
       > [334 / 1,365] Compiling absl/time/internal/cctz/src/time_zone_impl.cc; 3s linux-sandbox ... (12 actions, 11 running)
       > ERROR: /build/source/src/gui/dictionary_tool/BUILD.bazel:85:12: Executing genrule //gui/dictionary_tool:uic_dictionary_tool failed: (Exit 1): bash failed: error executing Genrule command (from target //gui/dictionary_tool:uic_dictionary_tool) /nix/store/hxrhz810ihz16cwcpl0rvl5j6maycqdz-bash/bin/bash -c ... (remaining 1 argument skipped)
       >
       > Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
       > gui/dictionary_tool/dictionary_tool.ui: Invalid class name: "::mozc::gui::DictionaryContentTableWidget"
       > File 'gui/dictionary_tool/dictionary_tool.ui' is not valid
       > Use --verbose_failures to see the command lines of failed build steps.
       > INFO: Elapsed time: 13.177s, Critical Path: 4.53s
       > INFO: 413 processes: 376 internal, 37 linux-sandbox.
       > ERROR: Build did NOT complete successfully
       > 
       For full logs, run:
         nix log /nix/store/5kp4ba6rz6l0bh3s1x9sab704b3q6jb4-mozc-2.30.5544.102.drv

Computing main repo mapping: 
Loading: 
Loading: 0 packages loaded
Analyzing: 6 targets (5 packages loaded, 0 targets configured)
Analyzing: 6 targets (5 packages loaded, 0 targets configured)

WARNING: /build/source/src/unix/emacs/BUILD.bazel:39:14: //unix/emacs:mozc.el is a source file, nothing will be built for it. If you want to build a target that consumes this file, try --compile_one_dependency
Analyzing: 6 targets (68 packages loaded, 541 targets configured)
[1 / 1] no actions running
Analyzing: 6 targets (68 packages loaded, 541 targets configured)
[1 / 1] no actions running
Analyzing: 6 targets (171 packages loaded, 2176 targets configured)
[6 / 7] Executing genrule //unix:icons; 0s linux-sandbox
DEBUG: Rule 'zip_code_jigyosyo' indicated that a canonical reproducible form can be obtained by modifying arguments integrity = "sha256-UjP8n30mZO6yyzXILngmHpRQJD74GM/Sf4I8RQfwcUw="
DEBUG: Repository zip_code_jigyosyo instantiated at:
  /build/source/src/WORKSPACE.bazel:277:13: in <toplevel>
Repository rule http_archive defined at:
  /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:387:31: in <toplevel>
DEBUG: Rule 'zip_code_ken_all' indicated that a canonical reproducible form can be obtained by modifying arguments integrity = "sha256-ukxfIHQeqjRlHL3qHigygGzRI0TF6hX1wOjiWDFJyDY="
DEBUG: Repository zip_code_ken_all instantiated at:
  /build/source/src/WORKSPACE.bazel:270:13: in <toplevel>
Repository rule http_archive defined at:
  /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:387:31: in <toplevel>
Analyzing: 6 targets (183 packages loaded, 5874 targets configured)
[7 / 7] no actions running
INFO: Analyzed 6 targets (183 packages loaded, 5974 targets configured).
[189 / 1,207] Compiling absl/time/internal/cctz/src/time_zone_impl.cc; 0s linux-sandbox ... (12 actions, 10 running)
[266 / 1,207] Compiling absl/time/internal/cctz/src/time_zone_impl.cc; 1s linux-sandbox ... (12 actions, 11 running)
[322 / 1,320] Compiling absl/time/internal/cctz/src/time_zone_impl.cc; 2s linux-sandbox ... (12 actions, 11 running)
[334 / 1,365] Compiling absl/time/internal/cctz/src/time_zone_impl.cc; 3s linux-sandbox ... (12 actions, 11 running)
ERROR: /build/source/src/gui/dictionary_tool/BUILD.bazel:85:12: Executing genrule //gui/dictionary_tool:uic_dictionary_tool failed: (Exit 1): bash failed: error executing Genrule command (from target //gui/dictionary_tool:uic_dictionar>

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
gui/dictionary_tool/dictionary_tool.ui: Invalid class name: "::mozc::gui::DictionaryContentTableWidget"
File 'gui/dictionary_tool/dictionary_tool.ui' is not valid
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 13.177s, Critical Path: 4.53s
INFO: 413 processes: 376 internal, 37 linux-sandbox.
ERROR: Build did NOT complete successfully

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261014.55bfb4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/j09c6s8p6jnf5sd0wvnfj96hivzixb3n-source`

### Notify maintainers

@berberman @GovanifY @musjj @pineapplehunter

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578288
