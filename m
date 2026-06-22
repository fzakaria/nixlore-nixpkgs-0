From: =?utf-8?q?Robin_Angel=C3=A9?= <git@robin4consulting.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clamav: warn that TCPSocket/TCPAddr are ignored under socket activation
Date: Mon, 22 Jun 2026 22:51:20 +0000
Message-ID: <534412.patch.ab6e1e9e8db4@nixpkgs.nixlore.dev>
In-Reply-To: <534412@nixpkgs.nixlore.dev>
References: <534412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534412/commits/ab6e1e9e8db4ccb07ab7e902bd9f655958e6ac68
X-GitHub-Login: RobinAngele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clamav daemon is socket-activated with only its unix `LocalSocket`. A socket-activated clamd uses only the file descriptors systemd passes and ignores `LocalSocket`/`TCPSocket`/`TCPAddr` from clamd.conf (undocumented upstream; see Debian #771911). Since `services.clamav.daemon.settings` accepts `TCPSocket`/
`TCPAddr`, users set them expecting clamd to listen on TCP — it never does, with no feedback. Real-world symptom: Nextcloud `files_antivirus` in daemon TCP mode then fails every upload with HTTP 415 "No connection to anti virus".

This adds a `warnings` entry pointing users to the unix socket, or to add the TCP listener to the socket unit. No behavior change.
---
[nixlore: this commit changes 52988 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/ab6e1e9e8db4ccb07ab7e902bd9f655958e6ac68.patch
