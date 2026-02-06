From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultimate-doom-builder: init at 0-unstable-2026-02-01
Date: Fri, 06 Feb 2026 13:19:29 +0000
Message-ID: <487610.r3763050935@nixpkgs.nixlore.dev>
In-Reply-To: <487610@nixpkgs.nixlore.dev>
References: <487610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487610#pullrequestreview-3763050935
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging this!! And welcome to nixpkgs. Some notes/observations:

- Please separate out adding yourself as maintainer into its own commit with the message: `maintainers: add sophronesis`
- Any particular reason for building this version instead of the latest commit? Their Flatpak builds on latest commit and I think the nix package should try to mirror that. If you want latest commit, change the version to: `0-unstable-<dateOfLatestCommit>`, adjust the rev/hash accordingly, and add `passthru.updateScript = unstableGitUpdater { };` somewhere in the derivation. The nixpkgs bot will open a pull request for you to review every so often.
- Can you add the [desktop file & icon](https://github.com/UltimateDoomBuilder/UltimateDoomBuilder/tree/master/flatpak) (or create your own) to the installPhase or postInstall? If you use upstream's, you'll have to patch it to be the right Exec. If you make your own, grep around nixpkgs for `makeDesktopItem` and `copyDesktopItems` for examples.

Getting a crash trying to add the wads from directory. Probably not an issue with the nix package

https://github.com/user-attachments/assets/a86e81cc-343e-4025-9aa1-ec610d200cf5

`/nix/store/giqd9bdr6v5ax686bhbfc5y211hdykd8-ultimate-doom-builder-2023-12-15T23/opt/UltimateDoomBuilder/.builder-wrapped: line 3: 279604 Killed                     /nix/store/6gp80ggaa5z39j2inrk62nv7l0rl542a-mono-6.14.1/bin/mono /nix/store/giqd9bdr6v5ax686bhbfc5y211hdykd8-ultimate-doom-builder-2023-12-15T23/opt/UltimateDoomBuilder/Builder.exe`

See below for build failure on aarch64.

## `nixpkgs-review` result for [#487610](https://github.com/NixOS/nixpkgs/pull/487610)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487610`
Commit: [`0e38b7c2000a68f96b19de89d4e319da2bc65c76`](https://github.com/NixOS/nixpkgs/commit/0e38b7c2000a68f96b19de89d4e319da2bc65c76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e38b7c2000a68f96b19de89d4e319da2bc65c76..pull/487610/head))
Merge: [`064dbf848e7e6ece34830e768ad401babd048fb2`](https://github.com/NixOS/nixpkgs/commit/064dbf848e7e6ece34830e768ad401babd048fb2)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/21751713485

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ultimate-doom-builder

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ultimate-doom-builder

---

Error logs: `aarch64-linux`

ultimate-doom-builder
<pre>libpng warning: Interlace handling should be turned on when using png_read_image
libpng warning: Interlace handling should be turned on when using png_read_image
libpng warning: Interlace handling should be turned on when using png_read_image
  BuilderModesMono -&gt; /build/source/Build/Plugins/BuilderModes.dll
  BuilderEffectsMono -&gt; /build/source/Build/Plugins/BuilderEffects.dll
  ColorPickerMono -&gt; /build/source/Build/Plugins/ColorPicker.dll
  TagExplorerMono -&gt; /build/source/Build/Plugins/TagExplorer.dll
  CommentsPanelMono -&gt; /build/source/Build/Plugins/CommentsPanel.dll
/build/source/Source/Plugins/NodesViewer/NodesViewerMode.cs(889,5): warning CS0162: Unreachable code detected [/build/source/Source/Plugins/NodesViewer/NodesViewerMono.csproj]
  NodesViewerMono -&gt; /build/source/Build/Plugins/NodesViewer.dll
  TagRangeMono -&gt; /build/source/Build/Plugins/TagRange.dll
  VisplaneExplorerMono -&gt; /build/source/Build/Plugins/VisplaneExplorer.dll
  SoundPropagationMono -&gt; /build/source/Build/Plugins/SoundPropagationMode.dll
  AutomapModeMono -&gt; /build/source/Build/Plugins/AutomapMode.dll
  ThreeDFloorModeMono -&gt; /build/source/Build/Plugins/ThreeDFloorMode.dll
  StairSectorBuilderMono -&gt; /build/source/Build/Plugins/StairSectorBuilder.dll
Source/Native/Matrix.cpp:30:10: fatal error: xmmintrin.h: No such file or directory
   30 | #include &lt;xmmintrin.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.</pre>
