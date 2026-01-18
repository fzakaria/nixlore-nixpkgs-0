From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.32.15 -> 2.33.2
Date: Sun, 18 Jan 2026 21:43:40 +0000
Message-ID: <481436.c3765778594@nixpkgs.nixlore.dev>
In-Reply-To: <481436@nixpkgs.nixlore.dev>
References: <481436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481436#issuecomment-3765778594
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to other maintainers of the awscli2 package: what do you think about removing the legacy awscli v1 package from nixpkgs?

AWS plans to stop maintaining it on July 15, 2026 (see https://github.com/aws/aws-cli/issues/9994) and the v1 package is not actively maintained in nixpkgs since v2 is the recommended replacement (v2 is available since 2020, 5 years ago).

Note after reviewing the packages using `awscli` v1:

* pacu: not compatible with awscli v1 (https://github.com/RhinoSecurityLabs/pacu/issues/446)
* nimbo: depends on awscli, but can removed because unmaintained since 2021 (https://github.com/NixOS/nixpkgs/pull/481444)
* python3Packages.aiobotocore: not needed with v3, awscli is removed from optional dependencies upstream (https://github.com/aio-libs/aiobotocore/pull/1435)
* python3Packages.s3fs: not needed with v2025.12.0, awscli is removed from optional dependencies upstream (https://github.com/fsspec/s3fs/pull/995)
* git-remote-codecommit: compatible + builds successfully with awscli2 (#481457)
* iceshelf: compatible + builds successfully with awscli2 (#481457)
* smart-open: compatible + builds successfully with awscli2 (#481457)
* fetchs3: fetcher looks compatible with AWS CLI v2 but need testing with an S3 server (#481457)
