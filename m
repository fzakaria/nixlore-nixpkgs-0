From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] google-cloud-sdk: move to pkgs/by-name
Date: Thu, 04 Sep 2025 08:10:43 +0000
Message-ID: <440085.patch.ff737fedfc41@nixpkgs.nixlore.dev>
In-Reply-To: <440085@nixpkgs.nixlore.dev>
References: <440085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440085/commits/ff737fedfc41c9391640079d4be9843155c8ec4b
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/alpha__init__.py      |   23 +
 .../go/google-cloud-sdk/beta__init__.py       |   23 +
 .../go/google-cloud-sdk/components.json       | 8104 +++++++++++++++++
 .../go/google-cloud-sdk/components.nix        |  191 +
 pkgs/by-name/go/google-cloud-sdk/data.nix     |   27 +
 .../go/google-cloud-sdk/gcloud-path.patch     |   44 +
 .../gsutil-disable-updates.patch              |   47 +
 pkgs/by-name/go/google-cloud-sdk/package.nix  |  192 +
 pkgs/by-name/go/google-cloud-sdk/update.sh    |   50 +
 .../google-cloud-sdk/withExtraComponents.nix  |   86 +
 .../admin/google-cloud-sdk/alpha__init__.py   |   23 -
 .../admin/google-cloud-sdk/beta__init__.py    |   23 -
 .../admin/google-cloud-sdk/components.json    | 8104 -----------------
 .../admin/google-cloud-sdk/components.nix     |  191 -
 pkgs/tools/admin/google-cloud-sdk/data.nix    |   27 -
 pkgs/tools/admin/google-cloud-sdk/default.nix |  191 -
 .../admin/google-cloud-sdk/gcloud-path.patch  |   44 -
 .../gsutil-disable-updates.patch              |   47 -
 pkgs/tools/admin/google-cloud-sdk/update.sh   |   50 -
 .../google-cloud-sdk/withExtraComponents.nix  |   86 -
 pkgs/top-level/all-packages.nix               |    4 -
 21 files changed, 8787 insertions(+), 8790 deletions(-)
 create mode 100755 pkgs/by-name/go/google-cloud-sdk/alpha__init__.py
 create mode 100755 pkgs/by-name/go/google-cloud-sdk/beta__init__.py
 create mode 100644 pkgs/by-name/go/google-cloud-sdk/components.json
 create mode 100644 pkgs/by-name/go/google-cloud-sdk/components.nix
 create mode 100644 pkgs/by-name/go/google-cloud-sdk/data.nix
 create mode 100644 pkgs/by-name/go/google-cloud-sdk/gcloud-path.patch
 create mode 100644 pkgs/by-name/go/google-cloud-sdk/gsutil-disable-updates.patch
 create mode 100644 pkgs/by-name/go/google-cloud-sdk/package.nix
 create mode 100755 pkgs/by-name/go/google-cloud-sdk/update.sh
 create mode 100644 pkgs/by-name/go/google-cloud-sdk/withExtraComponents.nix
 delete mode 100755 pkgs/tools/admin/google-cloud-sdk/alpha__init__.py
 delete mode 100755 pkgs/tools/admin/google-cloud-sdk/beta__init__.py
 delete mode 100644 pkgs/tools/admin/google-cloud-sdk/components.json
 delete mode 100644 pkgs/tools/admin/google-cloud-sdk/components.nix
 delete mode 100644 pkgs/tools/admin/google-cloud-sdk/data.nix
 delete mode 100644 pkgs/tools/admin/google-cloud-sdk/default.nix
 delete mode 100644 pkgs/tools/admin/google-cloud-sdk/gcloud-path.patch
 delete mode 100644 pkgs/tools/admin/google-cloud-sdk/gsutil-disable-updates.patch
 delete mode 100755 pkgs/tools/admin/google-cloud-sdk/update.sh
 delete mode 100644 pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix

[nixlore: this patch is 548695 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/go/google-cloud-sdk/alpha__init__.py b/pkgs/by-name/go/google-cloud-sdk/alpha__init__.py
diff --git a/pkgs/by-name/go/google-cloud-sdk/beta__init__.py b/pkgs/by-name/go/google-cloud-sdk/beta__init__.py
diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
diff --git a/pkgs/by-name/go/google-cloud-sdk/components.nix b/pkgs/by-name/go/google-cloud-sdk/components.nix
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
diff --git a/pkgs/by-name/go/google-cloud-sdk/gcloud-path.patch b/pkgs/by-name/go/google-cloud-sdk/gcloud-path.patch
diff --git a/pkgs/by-name/go/google-cloud-sdk/gsutil-disable-updates.patch b/pkgs/by-name/go/google-cloud-sdk/gsutil-disable-updates.patch
diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
diff --git a/pkgs/by-name/go/google-cloud-sdk/update.sh b/pkgs/by-name/go/google-cloud-sdk/update.sh
diff --git a/pkgs/by-name/go/google-cloud-sdk/withExtraComponents.nix b/pkgs/by-name/go/google-cloud-sdk/withExtraComponents.nix
diff --git a/pkgs/tools/admin/google-cloud-sdk/alpha__init__.py b/pkgs/tools/admin/google-cloud-sdk/alpha__init__.py
diff --git a/pkgs/tools/admin/google-cloud-sdk/beta__init__.py b/pkgs/tools/admin/google-cloud-sdk/beta__init__.py
diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
diff --git a/pkgs/tools/admin/google-cloud-sdk/components.nix b/pkgs/tools/admin/google-cloud-sdk/components.nix
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
diff --git a/pkgs/tools/admin/google-cloud-sdk/gcloud-path.patch b/pkgs/tools/admin/google-cloud-sdk/gcloud-path.patch
diff --git a/pkgs/tools/admin/google-cloud-sdk/gsutil-disable-updates.patch b/pkgs/tools/admin/google-cloud-sdk/gsutil-disable-updates.patch
diff --git a/pkgs/tools/admin/google-cloud-sdk/update.sh b/pkgs/tools/admin/google-cloud-sdk/update.sh
diff --git a/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix b/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ff737fedfc41c9391640079d4be9843155c8ec4b.patch
