From: "RobinAngele" <RobinAngele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/clamav: warn that TCPSocket/TCPAddr are ignored under socket activation
Date: Fri, 26 Jun 2026 05:36:08 +0000
Message-ID: <535489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535489
X-GitHub-Login: RobinAngele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clamav daemon is socket-activated with only its unix `LocalSocket`. A socket-activated clamd uses only the file descriptors systemd passes and ignores `LocalSocket`/`TCPSocket`/`TCPAddr` from clamd.conf (undocumented upstream; see Debian #771911). Since `services.clamav.daemon.settings` accepts `TCPSocket`/`TCPAddr`, users set them expecting clamd to listen on TCP -- it never does, with no feedback.

Real-world symptom: Nextcloud `files_antivirus` in daemon TCP mode then fails every upload with HTTP 415 "No connection to anti virus".

This adds a `warnings` entry pointing users to the unix socket, or to add the TCP listener to the socket unit. No behavior change.

Replaces #534412.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535489
base-commit: c540b7c87f2f84650507f6809d46a69ec1807dde
