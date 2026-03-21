From: "TomatoCream" <TomatoCream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] aeron, aeron-cpp: 1.50.2 -> 1.54.0
Date: Sat, 21 Mar 2026 13:47:11 +0000
Message-ID: <501950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501950
X-GitHub-Login: TomatoCream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
- Updated `aeron` from 1.50.2 to 1.54.0.
- Updated `aeron-cpp` from 1.50.2 to 1.54.0.
- Switched `aeron-cpp` to `jdk17` to match `aeron` and Aeron 1.54.0's Java requirement.
- Added the `--add-opens` flags required by Aeron 1.54.0 on JDK 17+ (`jdk.internal.misc`, `java.util.zip`, plus the pre-existing ones).
- Kept the CMake/Gradle bypass as patches so they fail loudly once they no longer apply.
- Updated `sbe-all` to 1.41.0 to match the version used by Aeron 1.54.0.
- Verified build and basic functionality on x86_64-linux:
    - Verified `aeron-media-driver` starts and shuts down cleanly.
    - Verified `aeron-archive-tool` loads and prints usage.
    - Verified `aeronmd -v` returns 1.54.0.

Release notes: https://github.com/real-logic/aeron/releases/tag/1.54.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501950
base-commit: accd9455e68493864e799b99e5c600c52044ae01
