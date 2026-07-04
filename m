From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_outfox_0.5.0-pre043_=E2=86=92_0.5.0-pre-043?= =?utf-8?q?-Final?=
Date: Sat, 04 Jul 2026 22:51:55 +0000
Message-ID: <538091.c4884053813@nixpkgs.nixlore.dev>
In-Reply-To: <538091@nixpkgs.nixlore.dev>
References: <538091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538091#issuecomment-4884053813
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
The version of OutFox in Nixpkgs is already the latest public release of 0.5.0-pre043-Final, and does not need to be updated at this time.

The `patchPhase` in the current derivation is necessary to strip the executable flag from 70 files in the `/share/OutFox/Appearance/` folder which incorrectly have it set. There are no  changes made by this derivation to the files in the release outside of this tweak, and the dynamic library location patches made by `autoPatchelfHook` to the OutFox executable that are standard practice due to NixOS's departure from the [FHS](https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard). In a future release of OutFox that fixes this, or if the Appearance folder is no longer shipped in the release tarball as OutFox diverges further from Stepmania, this step will be removed.
Per the discussion we had in the OutFox Discord, this is not the cause of the issues you experienced when trying to synchronize files between a portable install on a different distro and the non-portable install that is packaged in Nixpkgs.

Thanks for submitting this issue, I'm closing it as there are no fixes that can be done from the Nixpkgs side.
