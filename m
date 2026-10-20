From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mozc
Date: Tue, 20 Oct 2026 19:48:57 +0000
Message-ID: <576522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576522
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```nix
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      addons = with pkgs; [
        fcitx5-mozc
      ];
      waylandFrontend = true;
    };
  };
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/unstable/mozc.x86_64-linux

### Relevant log output
```console
'https://releases.nixos.org/nixos/unstable/nixos-26.11pre1097682.02c087f3fe67/nixexprs.tar.zst?narHash=sha256-ij8QUxzTOHovLrNOxVRx%2BRAhGQFOMsJbji0veiatH5k%3D' (2026-10-20)
error: Cannot build '/nix/store/mdafk67bs5r2i0g0xiifz1zv4wh5pfwv-mozc-2.30.5544.102.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/jjc0baw194d7vrdvdgswr4hj9f2rfmlk-mozc-2.30.5544.102
       Last 25 log lines:
       > DEBUG: Rule 'zip_code_jigyosyo' indicated that a canonical reproducible form can be obtained by modifying arguments integrity = "sha256-UjP8n30mZO6yyzXILngmHpRQJD74GM/Sf4I8RQfwcUw="
       > DEBUG: Repository zip_code_jigyosyo instantiated at:
       >   /build/source/src/WORKSPACE.bazel:277:13: in <toplevel>
       > Repository rule http_archive defined at:
       >   /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:387:31: in <toplevel>
       > DEBUG: Rule 'zip_code_ken_all' indicated that a canonical reproducible form can be obtained by modifying arguments integrity = "sha256-ukxfIHQeqjRlHL3qHigygGzRI0TF6hX1wOjiWDFJyDY="
       > DEBUG: Repository zip_code_ken_all instantiated at:
       >   /build/source/src/WORKSPACE.bazel:270:13: in <toplevel>
       > Repository rule http_archive defined at:
       >   /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:387:31: in <toplevel>
       > Analyzing: 6 targets (183 packages loaded, 5803 targets configured)
       > [7 / 7] no actions running
       > INFO: Analyzed 6 targets (183 packages loaded, 5974 targets configured).
       > [237 / 1,290] MozcRunBuildTool base/config_file_stream_data.inc; 0s linux-sandbox ... (30 actions, 18 running)
       > ERROR: /build/source/src/gui/dictionary_tool/BUILD.bazel:85:12: Executing genrule //gui/dictionary_tool:uic_dictionary_tool failed: (Exit 1): bash failed: error executing Genrule command (from target //gui/dictionary_tool:uic_dictionary_tool) /nix/store/hxrhz810ihz16cwcpl0rvl5j6maycqdz-bash/bin/bash -c ... (remaining 1 argument skipped)
       >
       > Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
       > gui/dictionary_tool/dictionary_tool.ui: Invalid class name: "::mozc::gui::DictionaryContentTableWidget"
       > File 'gui/dictionary_tool/dictionary_tool.ui' is not valid
       > [499 / 1,467] Compiling compress.c; 0s linux-sandbox ... (6 actions running)
       > Use --verbose_failures to see the command lines of failed build steps.
       > INFO: Elapsed time: 17.283s, Critical Path: 1.40s
       > INFO: 505 processes: 473 internal, 32 linux-sandbox.
       > ERROR: Build did NOT complete successfully
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0islhr2y63dadqn260crzzkhx2cyyv2h-source`

### Notify maintainers

@pineapplehunter

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576522
