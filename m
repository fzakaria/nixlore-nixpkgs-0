From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openttd{,-jgrpp}: modernize, add Darwin support
Date: Thu, 19 Nov 2026 02:42:04 +0000
Message-ID: <581254.r5968529000@nixpkgs.nixlore.dev>
In-Reply-To: <581254@nixpkgs.nixlore.dev>
References: <581254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581254#pullrequestreview-5968529000
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for making these updates.

The diff looks good.

I have built and tested this on `x86_64-linux`.

I found a bug in the documentation implementation, but it is a trivial upstream bug, not a Nixpkgs/NixOS issue.

Bug
Viewing the help files in a directory that contains a file with the same name as the expected name of the help file will use the local file instead of the OpenTTD provided file.

For example, when running OpenTTD from the root of Nixpkgs, Nixpkg's readme will be shown instead of OpenTTD's.

This happens because OpenTTD will [look at various paths](https://github.com/OpenTTD/OpenTTD/blob/14ec60f248547d4d062a1160f0fc26d742319888/src/help_gui.cpp#L47-L60
) to find the documentation and on Linux `SP_APPLICATION_BUNDLE_DIR` is unset so it ends up checking the current working directory.

Reviewed-by: magicquark <magicquark@users.noreply.github.com>
