From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Thu, 30 Jul 2026 17:32:19 +0000
Message-ID: <501444.c5134181567@nixpkgs.nixlore.dev>
In-Reply-To: <501444@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#issuecomment-5134181567
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed, rebased onto current master. Three fixes:

**1. Merge conflict resolved.** `sophronesis` is already in `maintainers/maintainer-list.nix` on master, so this PR's maintainer addition had become a duplicate and conflicted with a neighbouring entry. Dropped it - the PR is 6 files now instead of 7.

**2. `__structuredAttrs = true;` added** to `fastflix` and the four new python modules, required by [NPV-166](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166) for new packages.

**3. Wrapper arguments reworked**, because (2) broke the build:
```
<stdin>:62:6: error: #error makeCWrapper: Unknown argument ${qtWrapperArgs[@]}
```
`__structuredAttrs` turns `makeWrapperArgs` into a real bash array, so elements are passed verbatim - no word splitting and no `${...}` expansion. So `"--prefix PATH : ..."` arrived as one argument and `"\${qtWrapperArgs[@]}"` arrived literally. Now split into separate list elements, with `qtWrapperArgs` appended in `preFixup` where the shell array actually exists:
```nix
makeWrapperArgs = [
  "--prefix" "PATH" ":" (lib.makeBinPath [ ffmpeg mkvtoolnix tesseract ])
];

preFixup = ''
  makeWrapperArgs+=("''${qtWrapperArgs[@]}")
'';
```
This matches the pattern used by `plover`, `blink-qt` and `electron-cash`. All five attributes rebuilt on current master.

---

disclosure per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was drafted with Claude Code (claude-opus-5).
