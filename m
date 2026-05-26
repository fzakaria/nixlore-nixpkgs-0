From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions: Let's expose both extension version and file ID (instead of file ID alone)
Date: Tue, 26 May 2026 15:15:07 +0000
Message-ID: <524478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524478
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The automatically-packaged GNOME extensions currently use the "file ID" as `version`. Such file ID is a serial number https://extensions.gnome.org use to identify extension files of each version of an extension.

However, such ID is less informative and intuitive to users and extension developers compared to the three-number "shell version" most extension project uses to tag their releases. Such "shell version" is also the version presented to users who manually download extension files from `extensions.gnome.org`.

One use case is to inspect whether the diff of a commit has been included in the current extension package.

Take `gnomeExtensions.paperwm` as an example.

The upstream commit https://github.com/paperwm/PaperWM/pull/1010/commits/d9a4e5fced0bd5d0f708f924103d957d86a9661b fixes the extension PaperWM's behaviour on touchscreens.
The GitHub commit description page shows that the tag `v48.0.3` comes after such upstream commit, indicating that it has been released since version `48.0.3`.

For users who would like to know if such change is included in the Nixpkgs package `gnomeExtensions.paperwm`, it's natural that they can evaluate `pkgs.gnomeExtensions.paperwm.version`, only to find the file ID `"148"`. It is hart to find out which extension version corresponds to the file ID 148, and which file ID correspond to the version `48.0.3`. The current way to determine that would be manually downloading the PaperWM extension file with extension version 48.0.3 from https://extensions.gnome.org/extension/6099/paperwm/ and see the file ID `142` in the file name `paperwmpaperwm.github.com.v142.shell-extension.zip`.

Could we somehow fetch and expose both "file ID" and "shell version"?

## Unresolved question

Do we want to switch the `version` attribute value to "shell version" instead of "file ID"? That would make our version consistent with other package providers on Repology: E.g.: https://repology.org/project/gnome%3Apaperwm/versions
## Maintainers

- @honnip
- @jtojnar
- @NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524478
