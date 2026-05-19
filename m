From: "Test User" <test@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbz: wrap pactl and pw-metadata into PATH
Date: Tue, 19 May 2026 19:40:13 +0000
Message-ID: <522036.patch.5aa4ee8cc9a5@nixpkgs.nixlore.dev>
In-Reply-To: <522036@nixpkgs.nixlore.dev>
References: <522036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522036/commits/5aa4ee8cc9a5b076065898934f726eb5ed22352f
X-GitHub-Login: DArtagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qbz shells out to `pactl` (from pulseaudio) for PipeWire device
enumeration and sink management, and to `pw-metadata` (from pipewire)
for bit-perfect sample rate queries. Without these on PATH, the
PipeWire backend fails with "No such file or directory" when trying
to run pactl.
---
[nixlore: this commit changes 52365 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/5aa4ee8cc9a5b076065898934f726eb5ed22352f.patch
