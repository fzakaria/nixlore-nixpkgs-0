From: "Rohan" <rohan@coinzoom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: generate metadata correctly for abi variants
Date: Mon, 20 Jul 2026 10:55:10 +0000
Message-ID: <543811.patch.9e22abf3f7d8@nixpkgs.nixlore.dev>
In-Reply-To: <543811@nixpkgs.nixlore.dev>
References: <543811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543811/commits/9e22abf3f7d84ed94d2a648d552b48db797c345e
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because a single abi such as x86_64 can have multiple image variants which are not distinguished by checking only the
first tag. Android API 36x were particularly affected as they have both 4kb and 16kb memory page images.

Remove the inconsistent use of `tag` to determine the image path and ID. Instead the path is uniquely determined from
the source XML metadata's location while the `id` uses part of Google's `path` ID.

The `repo.json` is updated incrementally and the last version which was not affected by these issues was `a137f263af92`
so it has been regenerated based on that version.
---
 doc/languages-frameworks/android.section.md   |     2 +-
 .../androidenv/compose-android-packages.nix   |     2 +
 pkgs/development/mobile/androidenv/repo.json  | 14442 +++++-----------
 pkgs/development/mobile/androidenv/update.rb  |     9 +-
 4 files changed, 4180 insertions(+), 10275 deletions(-)

[nixlore: this patch is 1171198 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
diff --git a/pkgs/development/mobile/androidenv/update.rb b/pkgs/development/mobile/androidenv/update.rb

The whole patch: https://github.com/NixOS/nixpkgs/commit/9e22abf3f7d84ed94d2a648d552b48db797c345e.patch
