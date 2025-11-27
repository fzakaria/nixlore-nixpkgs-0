From: "zeus-x99" <zeus-x99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/frp: guard server-only systemd options
Date: Thu, 27 Nov 2025 16:12:29 +0000
Message-ID: <465661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465661
X-GitHub-Login: zeus-x99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
frp client units were emitting empty StateDirectoryMode/UMask values, which systemd rejects with “Failed to parse … Invalid argument”. These options are only meaningful for the server role.

###### Things done
- Only add StateDirectory/StateDirectoryMode/UMask when role == server; also set StateDirectory="frp" explicitly.
- Built nixosTests.frp locally.

###### Testing
- nixosTests.frp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/465661
base-commit: 4cb4cad37637078b73196980f40961e9946da427
