From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ctranslate2: fix CMake 4 compatibility
Date: Thu, 09 Oct 2025 14:21:29 +0000
Message-ID: <450313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450313
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a patch file to update cmake_minimum_required from 3.7 to 3.10 in the main CMakeLists.txt files. Keeps the existing postPatch for vendored dependencies since those are git submodules that can't be easily patched with patch files.

CMake 4 doesn't support versions older than 3.5, and versions between 3.5-3.10 are deprecated.

Upstream is working on a similar fix in https://github.com/OpenNMT/CTranslate2/pull/1907

Fixes: #450258

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450313
base-commit: 412dca48b8ed9dd65c2b3831fdf59eaa595e5403
