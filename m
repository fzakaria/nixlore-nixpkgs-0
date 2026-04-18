From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] dotnet: combine binary and source release directories
Date: Sat, 18 Apr 2026 16:21:47 +0000
Message-ID: <511181.patch.2f03127f8219@nixpkgs.nixlore.dev>
In-Reply-To: <511181@nixpkgs.nixlore.dev>
References: <511181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511181/commits/2f03127f821990dc38c54c092bd67d4200dc6b7d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4eee53690d3e6759d999426ee3de983ae462e4d9)
---
 .../compilers/dotnet/10.0.2xx/default.nix     |  11 +
 .../compilers/dotnet/10.0.2xx/deps.json       |  50 ++
 .../dotnet/10.0.2xx/release-info.json         |   5 +
 .../compilers/dotnet/10.0.2xx/release.json    |  11 +
 .../compilers/dotnet/10.0/bootstrap-sdk.nix   | 588 +++++++++++++
 .../compilers/dotnet/10.0/default.nix         |  11 +
 .../compilers/dotnet/10.0/deps.json           |  50 ++
 .../compilers/dotnet/10.0/release-info.json   |   5 +
 .../compilers/dotnet/10.0/release.json        |  11 +
 .../compilers/dotnet/10.0/releases.nix        | 627 ++++++++++++++
 .../compilers/dotnet/10/bootstrap-sdk.nix     | 588 -------------
 .../compilers/dotnet/10/default.nix           |  11 -
 .../development/compilers/dotnet/10/deps.json |  50 --
 .../compilers/dotnet/10/release-info.json     |   5 -
 .../compilers/dotnet/10/release.json          |  11 -
 .../compilers/dotnet/10_0_2xx/default.nix     |  11 -
 .../compilers/dotnet/10_0_2xx/deps.json       |  50 --
 .../dotnet/10_0_2xx/release-info.json         |   5 -
 .../compilers/dotnet/10_0_2xx/release.json    |  11 -
 .../compilers/dotnet/11.0/bootstrap-sdk.nix   | 588 +++++++++++++
 .../compilers/dotnet/11.0/default.nix         |  12 +
 .../compilers/dotnet/11.0/deps.json           |  50 ++
 .../compilers/dotnet/11.0/release-info.json   |   5 +
 .../compilers/dotnet/11.0/release.json        |  11 +
 .../compilers/dotnet/11.0/releases.nix        | 586 +++++++++++++
 .../compilers/dotnet/11/bootstrap-sdk.nix     | 588 -------------
 .../compilers/dotnet/11/default.nix           |  12 -
 .../development/compilers/dotnet/11/deps.json |  50 --
 .../compilers/dotnet/11/release-info.json     |   5 -
 .../compilers/dotnet/11/release.json          |  11 -
 .../compilers/dotnet/6.0/releases.nix         | 737 ++++++++++++++++
 .../compilers/dotnet/7.0/releases.nix         | 818 ++++++++++++++++++
 .../compilers/dotnet/8.0/bootstrap-sdk.nix    | 748 ++++++++++++++++
 .../compilers/dotnet/8.0/default.nix          |  11 +
 .../compilers/dotnet/8.0/deps.json            | 110 +++
 .../compilers/dotnet/8.0/release-info.json    |   5 +
 .../compilers/dotnet/8.0/release.json         |  10 +
 .../compilers/dotnet/8.0/releases.nix         | 787 +++++++++++++++++
 .../compilers/dotnet/8/bootstrap-sdk.nix      | 748 ----------------
 .../compilers/dotnet/8/default.nix            |  11 -
 pkgs/development/compilers/dotnet/8/deps.json | 110 ---
 .../compilers/dotnet/8/release-info.json      |   5 -
 .../compilers/dotnet/8/release.json           |  10 -
 .../compilers/dotnet/9.0/bootstrap-sdk.nix    | 528 +++++++++++
 .../compilers/dotnet/9.0/default.nix          |  11 +
 .../compilers/dotnet/9.0/deps.json            |  50 ++
 .../compilers/dotnet/9.0/release-info.json    |   5 +
 .../compilers/dotnet/9.0/release.json         |  10 +
 .../compilers/dotnet/9.0/releases.nix         | 567 ++++++++++++
 .../compilers/dotnet/9/bootstrap-sdk.nix      | 528 -----------
 .../compilers/dotnet/9/default.nix            |  11 -
 pkgs/development/compilers/dotnet/9/deps.json |  50 --
 .../compilers/dotnet/9/release-info.json      |   5 -
 .../compilers/dotnet/9/release.json           |  10 -
 pkgs/development/compilers/dotnet/default.nix |  23 +-
 pkgs/development/compilers/dotnet/update.sh   |   2 +-
 .../compilers/dotnet/versions/10.0.nix        | 627 --------------
 .../compilers/dotnet/versions/11.0.nix        | 586 -------------
 .../compilers/dotnet/versions/6.0.nix         | 737 ----------------
 .../compilers/dotnet/versions/7.0.nix         | 818 ------------------
 .../compilers/dotnet/versions/8.0.nix         | 787 -----------------
 .../compilers/dotnet/versions/9.0.nix         | 567 ------------
 62 files changed, 7030 insertions(+), 7031 deletions(-)
 create mode 100644 pkgs/development/compilers/dotnet/10.0.2xx/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/10.0.2xx/deps.json
 create mode 100644 pkgs/development/compilers/dotnet/10.0.2xx/release-info.json
 create mode 100644 pkgs/development/compilers/dotnet/10.0.2xx/release.json
 create mode 100644 pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix
 create mode 100644 pkgs/development/compilers/dotnet/10.0/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/10.0/deps.json
 create mode 100644 pkgs/development/compilers/dotnet/10.0/release-info.json
 create mode 100644 pkgs/development/compilers/dotnet/10.0/release.json
 create mode 100644 pkgs/development/compilers/dotnet/10.0/releases.nix
 delete mode 100644 pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix
 delete mode 100644 pkgs/development/compilers/dotnet/10/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/10/deps.json
 delete mode 100644 pkgs/development/compilers/dotnet/10/release-info.json
 delete mode 100644 pkgs/development/compilers/dotnet/10/release.json
 delete mode 100644 pkgs/development/compilers/dotnet/10_0_2xx/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/10_0_2xx/deps.json
 delete mode 100644 pkgs/development/compilers/dotnet/10_0_2xx/release-info.json
 delete mode 100644 pkgs/development/compilers/dotnet/10_0_2xx/release.json
 create mode 100644 pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
 create mode 100644 pkgs/development/compilers/dotnet/11.0/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/11.0/deps.json
 create mode 100644 pkgs/development/compilers/dotnet/11.0/release-info.json
 create mode 100644 pkgs/development/compilers/dotnet/11.0/release.json
 create mode 100644 pkgs/development/compilers/dotnet/11.0/releases.nix
 delete mode 100644 pkgs/development/compilers/dotnet/11/bootstrap-sdk.nix
 delete mode 100644 pkgs/development/compilers/dotnet/11/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/11/deps.json
 delete mode 100644 pkgs/development/compilers/dotnet/11/release-info.json
 delete mode 100644 pkgs/development/compilers/dotnet/11/release.json
 create mode 100644 pkgs/development/compilers/dotnet/6.0/releases.nix
 create mode 100644 pkgs/development/compilers/dotnet/7.0/releases.nix
 create mode 100644 pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix
 create mode 100644 pkgs/development/compilers/dotnet/8.0/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/8.0/deps.json
 create mode 100644 pkgs/development/compilers/dotnet/8.0/release-info.json
 create mode 100644 pkgs/development/compilers/dotnet/8.0/release.json
 create mode 100644 pkgs/development/compilers/dotnet/8.0/releases.nix
 delete mode 100644 pkgs/development/compilers/dotnet/8/bootstrap-sdk.nix
 delete mode 100644 pkgs/development/compilers/dotnet/8/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/8/deps.json
 delete mode 100644 pkgs/development/compilers/dotnet/8/release-info.json
 delete mode 100644 pkgs/development/compilers/dotnet/8/release.json
 create mode 100644 pkgs/development/compilers/dotnet/9.0/bootstrap-sdk.nix
 create mode 100644 pkgs/development/compilers/dotnet/9.0/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/9.0/deps.json
 create mode 100644 pkgs/development/compilers/dotnet/9.0/release-info.json
 create mode 100644 pkgs/development/compilers/dotnet/9.0/release.json
 create mode 100644 pkgs/development/compilers/dotnet/9.0/releases.nix
 delete mode 100644 pkgs/development/compilers/dotnet/9/bootstrap-sdk.nix
 delete mode 100644 pkgs/development/compilers/dotnet/9/default.nix
 delete mode 100644 pkgs/development/compilers/dotnet/9/deps.json
 delete mode 100644 pkgs/development/compilers/dotnet/9/release-info.json
 delete mode 100644 pkgs/development/compilers/dotnet/9/release.json
 delete mode 100644 pkgs/development/compilers/dotnet/versions/10.0.nix
 delete mode 100644 pkgs/development/compilers/dotnet/versions/11.0.nix
 delete mode 100644 pkgs/development/compilers/dotnet/versions/6.0.nix
 delete mode 100644 pkgs/development/compilers/dotnet/versions/7.0.nix
 delete mode 100644 pkgs/development/compilers/dotnet/versions/8.0.nix
 delete mode 100644 pkgs/development/compilers/dotnet/versions/9.0.nix

[nixlore: this patch is 708213 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/dotnet/10.0.2xx/default.nix b/pkgs/development/compilers/dotnet/10.0.2xx/default.nix
diff --git a/pkgs/development/compilers/dotnet/10.0.2xx/deps.json b/pkgs/development/compilers/dotnet/10.0.2xx/deps.json
diff --git a/pkgs/development/compilers/dotnet/10.0.2xx/release-info.json b/pkgs/development/compilers/dotnet/10.0.2xx/release-info.json
diff --git a/pkgs/development/compilers/dotnet/10.0.2xx/release.json b/pkgs/development/compilers/dotnet/10.0.2xx/release.json
diff --git a/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/10.0/bootstrap-sdk.nix
diff --git a/pkgs/development/compilers/dotnet/10.0/default.nix b/pkgs/development/compilers/dotnet/10.0/default.nix
diff --git a/pkgs/development/compilers/dotnet/10.0/deps.json b/pkgs/development/compilers/dotnet/10.0/deps.json
diff --git a/pkgs/development/compilers/dotnet/10.0/release-info.json b/pkgs/development/compilers/dotnet/10.0/release-info.json
diff --git a/pkgs/development/compilers/dotnet/10.0/release.json b/pkgs/development/compilers/dotnet/10.0/release.json
diff --git a/pkgs/development/compilers/dotnet/10.0/releases.nix b/pkgs/development/compilers/dotnet/10.0/releases.nix
diff --git a/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix
diff --git a/pkgs/development/compilers/dotnet/10/default.nix b/pkgs/development/compilers/dotnet/10/default.nix
diff --git a/pkgs/development/compilers/dotnet/10/deps.json b/pkgs/development/compilers/dotnet/10/deps.json
diff --git a/pkgs/development/compilers/dotnet/10/release-info.json b/pkgs/development/compilers/dotnet/10/release-info.json
diff --git a/pkgs/development/compilers/dotnet/10/release.json b/pkgs/development/compilers/dotnet/10/release.json
diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/default.nix b/pkgs/development/compilers/dotnet/10_0_2xx/default.nix
diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/deps.json b/pkgs/development/compilers/dotnet/10_0_2xx/deps.json
diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/release-info.json b/pkgs/development/compilers/dotnet/10_0_2xx/release-info.json
diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/release.json b/pkgs/development/compilers/dotnet/10_0_2xx/release.json
diff --git a/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/11.0/bootstrap-sdk.nix
diff --git a/pkgs/development/compilers/dotnet/11.0/default.nix b/pkgs/development/compilers/dotnet/11.0/default.nix
diff --git a/pkgs/development/compilers/dotnet/11.0/deps.json b/pkgs/development/compilers/dotnet/11.0/deps.json
diff --git a/pkgs/development/compilers/dotnet/11.0/release-info.json b/pkgs/development/compilers/dotnet/11.0/release-info.json
diff --git a/pkgs/development/compilers/dotnet/11.0/release.json b/pkgs/development/compilers/dotnet/11.0/release.json
diff --git a/pkgs/development/compilers/dotnet/11.0/releases.nix b/pkgs/development/compilers/dotnet/11.0/releases.nix
diff --git a/pkgs/development/compilers/dotnet/11/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/11/bootstrap-sdk.nix
diff --git a/pkgs/development/compilers/dotnet/11/default.nix b/pkgs/development/compilers/dotnet/11/default.nix
diff --git a/pkgs/development/compilers/dotnet/11/deps.json b/pkgs/development/compilers/dotnet/11/deps.json
diff --git a/pkgs/development/compilers/dotnet/11/release-info.json b/pkgs/development/compilers/dotnet/11/release-info.json
diff --git a/pkgs/development/compilers/dotnet/11/release.json b/pkgs/development/compilers/dotnet/11/release.json
diff --git a/pkgs/development/compilers/dotnet/6.0/releases.nix b/pkgs/development/compilers/dotnet/6.0/releases.nix
diff --git a/pkgs/development/compilers/dotnet/7.0/releases.nix b/pkgs/development/compilers/dotnet/7.0/releases.nix
diff --git a/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/8.0/bootstrap-sdk.nix
diff --git a/pkgs/development/compilers/dotnet/8.0/default.nix b/pkgs/development/compilers/dotnet/8.0/default.nix
diff --git a/pkgs/development/compilers/dotnet/8.0/deps.json b/pkgs/development/compilers/dotnet/8.0/deps.json
diff --git a/pkgs/development/compilers/dotnet/8.0/release-info.json b/pkgs/development/compilers/dotnet/8.0/release-info.json
diff --git a/pkgs/development/compilers/dotnet/8.0/release.json b/pkgs/development/compilers/dotnet/8.0/release.json
diff --git a/pkgs/development/compilers/dotnet/8.0/releases.nix b/pkgs/development/compilers/dotnet/8.0/releases.nix
diff --git a/pkgs/development/compilers/dotnet/8/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/8/bootstrap-sdk.nix
diff --git a/pkgs/development/compilers/dotnet/8/default.nix b/pkgs/development/compilers/dotnet/8/default.nix
diff --git a/pkgs/development/compilers/dotnet/8/deps.json b/pkgs/development/compilers/dotnet/8/deps.json
diff --git a/pkgs/development/compilers/dotnet/8/release-info.json b/pkgs/development/compilers/dotnet/8/release-info.json
diff --git a/pkgs/development/compilers/dotnet/8/release.json b/pkgs/development/compilers/dotnet/8/release.json
diff --git a/pkgs/development/compilers/dotnet/9.0/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/9.0/bootstrap-sdk.nix
diff --git a/pkgs/development/compilers/dotnet/9.0/default.nix b/pkgs/development/compilers/dotnet/9.0/default.nix
diff --git a/pkgs/development/compilers/dotnet/9.0/deps.json b/pkgs/development/compilers/dotnet/9.0/deps.json
diff --git a/pkgs/development/compilers/dotnet/9.0/release-info.json b/pkgs/development/compilers/dotnet/9.0/release-info.json
diff --git a/pkgs/development/compilers/dotnet/9.0/release.json b/pkgs/development/compilers/dotnet/9.0/release.json
diff --git a/pkgs/development/compilers/dotnet/9.0/releases.nix b/pkgs/development/compilers/dotnet/9.0/releases.nix
diff --git a/pkgs/development/compilers/dotnet/9/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/9/bootstrap-sdk.nix
diff --git a/pkgs/development/compilers/dotnet/9/default.nix b/pkgs/development/compilers/dotnet/9/default.nix
diff --git a/pkgs/development/compilers/dotnet/9/deps.json b/pkgs/development/compilers/dotnet/9/deps.json
diff --git a/pkgs/development/compilers/dotnet/9/release-info.json b/pkgs/development/compilers/dotnet/9/release-info.json
diff --git a/pkgs/development/compilers/dotnet/9/release.json b/pkgs/development/compilers/dotnet/9/release.json
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
diff --git a/pkgs/development/compilers/dotnet/versions/10.0.nix b/pkgs/development/compilers/dotnet/versions/10.0.nix
diff --git a/pkgs/development/compilers/dotnet/versions/11.0.nix b/pkgs/development/compilers/dotnet/versions/11.0.nix
diff --git a/pkgs/development/compilers/dotnet/versions/6.0.nix b/pkgs/development/compilers/dotnet/versions/6.0.nix
diff --git a/pkgs/development/compilers/dotnet/versions/7.0.nix b/pkgs/development/compilers/dotnet/versions/7.0.nix
diff --git a/pkgs/development/compilers/dotnet/versions/8.0.nix b/pkgs/development/compilers/dotnet/versions/8.0.nix
diff --git a/pkgs/development/compilers/dotnet/versions/9.0.nix b/pkgs/development/compilers/dotnet/versions/9.0.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2f03127f821990dc38c54c092bd67d4200dc6b7d.patch
