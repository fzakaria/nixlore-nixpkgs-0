From: "RobinAngele" <RobinAngele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/clamav: warn that TCPSocket/TCPAddr are ignored under socket activation
Date: Mon, 22 Jun 2026 22:51:19 +0000
Message-ID: <534412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534412
X-GitHub-Login: RobinAngele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clamav daemon is socket-activated with only its unix `LocalSocket`. A socket-activated clamd uses only the file descriptors systemd passes and ignores `LocalSocket`/`TCPSocket`/`TCPAddr` from clamd.conf (undocumented upstream; see Debian #771911). Since `services.clamav.daemon.settings` accepts `TCPSocket`/ `TCPAddr`, users set them expecting clamd to listen on TCP — it never does, with no feedback. Real-world symptom: Nextcloud `files_antivirus` in daemon TCP mode then fails every upload with HTTP 415 "No connection to anti virus".

This adds a `warnings` entry pointing users to the unix socket, or to add the TCP listener to the socket unit. No behavior change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534412
base-commit: c5eb3665248bb692552e36fa97a2be060c5be536
