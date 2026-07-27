From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] piper-tts: add piperTtsVoices and a withVoices wrapper
Date: Mon, 27 Jul 2026 15:40:48 +0000
Message-ID: <546341.patch.22a4d4713249@nixpkgs.nixlore.dev>
In-Reply-To: <546341@nixpkgs.nixlore.dev>
References: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341/commits/22a4d4713249a6bb1980fb8e47344d0e3f0f7db5
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add piperTtsVoices, packaging every model in rhasspy/piper-voices as
its own derivation, generated from voices.json with hashes pinned in
file-hashes.json. Add piper-tts.withVoices, a wrapper that symlinks a
chosen subset of voices into piper's data-dir (and, if any selected
voice is Chinese, wires up g2pw-model and switches to the withZh
build).

Use a packaged voice (en_US-amy-medium) instead of the checked-in
test fixture when building libpiper's test suite, now that a real
voice is available as a build input.

Add passthru tests wrapper-all to build a wrapper containing every voice and
synthesizes to checks each voice actually produces audio.

Add update-piper-voices.sh to bump the pinned rev and regenerate
voices.json/file-hashes.json from HuggingFace's tree API.

Assisted-by: Claude Sonnet 5 Medium
---
 .../pi/piper-tts/add-download-flag.patch      |   30 -
 .../pi/piper-tts/add-extra-models-flag.patch  |   90 +
 pkgs/by-name/pi/piper-tts/package.nix         |   55 +-
 pkgs/by-name/pi/piper-tts/voices/default.nix  |   89 +
 .../pi/piper-tts/voices/file-hashes.json      | 2042 +++++
 .../piper-tts/voices/update-piper-voices.sh   |  283 +
 pkgs/by-name/pi/piper-tts/voices/voices.json  | 7782 +++++++++++++++++
 pkgs/by-name/pi/piper-tts/wrapper.nix         |   40 +
 pkgs/top-level/all-packages.nix               |    2 +
 9 files changed, 10372 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/pi/piper-tts/add-download-flag.patch
 create mode 100644 pkgs/by-name/pi/piper-tts/add-extra-models-flag.patch
 create mode 100644 pkgs/by-name/pi/piper-tts/voices/default.nix
 create mode 100644 pkgs/by-name/pi/piper-tts/voices/file-hashes.json
 create mode 100755 pkgs/by-name/pi/piper-tts/voices/update-piper-voices.sh
 create mode 100644 pkgs/by-name/pi/piper-tts/voices/voices.json
 create mode 100644 pkgs/by-name/pi/piper-tts/wrapper.nix

[nixlore: this patch is 368242 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/pi/piper-tts/add-download-flag.patch b/pkgs/by-name/pi/piper-tts/add-download-flag.patch
diff --git a/pkgs/by-name/pi/piper-tts/add-extra-models-flag.patch b/pkgs/by-name/pi/piper-tts/add-extra-models-flag.patch
diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
diff --git a/pkgs/by-name/pi/piper-tts/voices/default.nix b/pkgs/by-name/pi/piper-tts/voices/default.nix
diff --git a/pkgs/by-name/pi/piper-tts/voices/file-hashes.json b/pkgs/by-name/pi/piper-tts/voices/file-hashes.json
diff --git a/pkgs/by-name/pi/piper-tts/voices/update-piper-voices.sh b/pkgs/by-name/pi/piper-tts/voices/update-piper-voices.sh
diff --git a/pkgs/by-name/pi/piper-tts/voices/voices.json b/pkgs/by-name/pi/piper-tts/voices/voices.json
diff --git a/pkgs/by-name/pi/piper-tts/wrapper.nix b/pkgs/by-name/pi/piper-tts/wrapper.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/22a4d4713249a6bb1980fb8e47344d0e3f0f7db5.patch
