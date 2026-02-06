From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitlab: 18.7.2 -> 18.8.3
Date: Fri, 06 Feb 2026 16:02:27 +0000
Message-ID: <487670.patch.3af723f293e7@nixpkgs.nixlore.dev>
In-Reply-To: <487670@nixpkgs.nixlore.dev>
References: <487670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487670/commits/3af723f293e7add46e0293b83ae9429f8a4082ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://about.gitlab.com/releases/2026/01/15/gitlab-18-8-released/
https://about.gitlab.com/releases/2026/02/04/gitlab-18-8-3-released/

This update breaks the normal update.py flow partially.
The frontend_islands hash doesn't update automatically, and as this seems
to be fixed in GitLab master, I don't care to fix the update script for
that short period.

Gitaly's git build doesn't use tagged versions anymore, but commits.
This lead to a change in the update script that finds out what the last
major version is. Because nix-update can't be used (version has no relation
with src.rev), the update script was extended with a manual updater.

(cherry picked from commit f345bd77f7855b5eeb97fddc28b86bab1582478c)
---
 pkgs/by-name/gi/gitaly/git-data.json          |    5 +
 pkgs/by-name/gi/gitaly/git.nix                |   17 +-
 pkgs/by-name/gi/gitaly/package.nix            |    4 +-
 .../gi/gitlab-container-registry/package.nix  |    6 +-
 .../code-parser.nix                           |    6 +-
 .../gitlab-elasticsearch-indexer/package.nix  |    6 +-
 pkgs/by-name/gi/gitlab-pages/package.nix      |    4 +-
 pkgs/by-name/gi/gitlab/data.json              |   20 +-
 .../gi/gitlab/ee-frontend-islands-yarn.lock   | 5427 +++++++++++++++++
 .../gi/gitlab/gitlab-workhorse/default.nix    |    2 +-
 pkgs/by-name/gi/gitlab/package.nix            |   12 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile        |   22 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock   |   76 +-
 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix     |  111 +-
 pkgs/by-name/gi/gitlab/update.py              |   52 +-
 15 files changed, 5647 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/gi/gitaly/git-data.json
 create mode 100644 pkgs/by-name/gi/gitlab/ee-frontend-islands-yarn.lock

[nixlore: this patch is 300582 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/gi/gitaly/git-data.json b/pkgs/by-name/gi/gitaly/git-data.json
diff --git a/pkgs/by-name/gi/gitaly/git.nix b/pkgs/by-name/gi/gitaly/git.nix
diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
diff --git a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/code-parser.nix b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/code-parser.nix
diff --git a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
diff --git a/pkgs/by-name/gi/gitlab/ee-frontend-islands-yarn.lock b/pkgs/by-name/gi/gitlab/ee-frontend-islands-yarn.lock
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
diff --git a/pkgs/by-name/gi/gitlab/update.py b/pkgs/by-name/gi/gitlab/update.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/3af723f293e7add46e0293b83ae9429f8a4082ae.patch
