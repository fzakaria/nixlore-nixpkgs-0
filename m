From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ytui-music: 2.0.0-rc1 -> 2.0.0-rc1-unstable-2025-03-03 after unbreak
Date: Fri, 14 Nov 2025 04:41:05 +0000
Message-ID: <461301.c3530809225@nixpkgs.nixlore.dev>
In-Reply-To: <461301@nixpkgs.nixlore.dev>
References: <461301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461301#issuecomment-3530809225
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/ea311446bcd1f8014576ad3349f175bb4d5d96f4/pkgs/README.md?plain=1#L475-L477

I understood the document to mean that we should respect tagged major versions if the repository has suitable but older SemVer tags.
Instead, I chose `hardcodeZeroVersion` for this PR. 
In my view, the package's upstream does not have suitable older tags because the main tag (not the branch) is newer and more suitable than `2.0.0-rc`.

https://github.com/NixOS/nixpkgs/blob/fd06146678238e52759dd52ba8cff6ddd9f99374/pkgs/common-updater/unstable-updater.nix#L19

However, if we can only consider updater behaviors, it appears we can keep the `2.0.0-` prefix if we adjust the tag format and converter in `unstableGitUpdater` like the `picom-pijulius` package did.

https://github.com/NixOS/nixpkgs/blob/fd06146678238e52759dd52ba8cff6ddd9f99374/pkgs/by-name/pi/picom-pijulius/package.nix#L22-L27

Should I switch to this approach?
